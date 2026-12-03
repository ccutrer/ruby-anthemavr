# frozen_string_literal: true

require_relative "lib/anthem/avr/version"

Gem::Specification.new do |spec|
  spec.name          = "anthemavr"
  spec.version       = AnthemAVR::VERSION
  spec.authors       = ["Cody Cutrer"]
  spec.email         = ["cody@cutrer.us"]

  spec.summary       = "Ruby Library and Homie MQTT Bridge for Anthem AVRs"
  spec.homepage      = "https://github.com/ccutrer/ruby-anthemavr"
  spec.license       = "MIT"
  spec.metadata = {
    "rubygems_mfa_required" => "true"
  }

  spec.files = Dir["{exe,lib}/**/*"]
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.required_ruby_version = ">= 3.3"

  spec.add_dependency "ccutrer-serialport", "~> 1.1"
  spec.add_dependency "homie-mqtt", "~> 1.2"
  spec.add_dependency "net-telnet-rfc2217", "~> 1.0"
  spec.add_dependency "thor", "~> 1.1"
end
