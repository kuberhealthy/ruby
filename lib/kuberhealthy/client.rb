require 'json'
require 'net/http'
require 'uri'

module Kuberhealthy
  module Client
    module_function

    # Fetch the Kuberhealthy reporting endpoint from the environment.
    def reporting_url
      url = ENV['KH_REPORTING_URL']
      return url if url && !url.empty?
      raise 'KH_REPORTING_URL not set'
    end

    # Fetch the unique run identifier from the environment.
    def run_uuid
      uuid = ENV['KH_RUN_UUID']
      return uuid if uuid && !uuid.empty?
      raise 'KH_RUN_UUID not set'
    end

    # Send a status report back to Kuberhealthy.
    def post_status(ok:, errors: [])
      uri = URI(reporting_url)
      req = Net::HTTP::Post.new(uri)
      req['Content-Type'] = 'application/json'
      req['kh-run-uuid'] = run_uuid
      req.body = JSON.generate({ ok: ok, errors: errors })
      Net::HTTP.start(uri.hostname, uri.port, use_ssl: uri.scheme == 'https') do |http|
        http.request(req)
      end
    end

    # Report success to Kuberhealthy.
    def report_success
      post_status(ok: true, errors: [])
    end

    # Report failure to Kuberhealthy with messages.
    def report_failure(messages)
      post_status(ok: false, errors: messages)
    end
  end
end
