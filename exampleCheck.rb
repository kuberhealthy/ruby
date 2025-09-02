#!/usr/bin/env ruby

require 'kuberhealthy/client'

begin
  # TODO: add check logic here. For now, always succeed.
  Kuberhealthy::Client.report_success
rescue StandardError => e
  Kuberhealthy::Client.report_failure([e.message])
end
