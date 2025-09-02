require_relative 'lib/kuberhealthy/version'

Gem::Specification.new do |spec|
  spec.name          = 'kuberhealthy-client'
  spec.version       = Kuberhealthy::VERSION
  spec.authors       = ['Kuberhealthy Maintainers']
  spec.summary       = 'Ruby client for reporting Kuberhealthy check results'
  spec.description   = 'A simple helper library for sending check results back to Kuberhealthy.'
  spec.homepage      = 'https://github.com/kuberhealthy/ruby'
  spec.required_ruby_version = '>= 2.5'

  spec.files         = Dir['lib/**/*.rb']
  spec.require_paths = ['lib']

  spec.metadata['allowed_push_host'] = "https://rubygems.pkg.github.com/#{ENV['GITHUB_REPOSITORY_OWNER']}"
end
