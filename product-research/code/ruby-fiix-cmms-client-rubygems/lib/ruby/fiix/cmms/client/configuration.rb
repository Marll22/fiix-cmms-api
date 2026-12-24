# frozen_string_literal: true

module Ruby
  module Fiix
    module Cmms
      module Client
        class Configuration
          REQUIRED_ATTRIBUTES = %i[subdomain api_key access_key api_secret].freeze

          attr_accessor :subdomain, :api_key, :access_key, :api_secret

          def initialize(subdomain: nil, api_key: nil, access_key: nil, api_secret: nil)
            @subdomain = subdomain
            @api_key = api_key
            @access_key = access_key
            @api_secret = api_secret
          end

          def validate!
            REQUIRED_ATTRIBUTES.each do |attr|
              value = send(attr)
              raise ConfigurationError, "#{attr} is required" if value.nil? || value.to_s.empty?
            end
          end
        end
      end
    end
  end
end
