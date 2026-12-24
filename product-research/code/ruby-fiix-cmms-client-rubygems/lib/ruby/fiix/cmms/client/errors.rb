# frozen_string_literal: true

module Ruby
  module Fiix
    module Cmms
      module Client
        class Error < StandardError; end

        class ConfigurationError < Error; end

        class ConnectionError < Error; end

        class ApiError < Error
          attr_reader :response

          def initialize(message, response: nil)
            @response = response
            super(message)
          end
        end
      end
    end
  end
end
