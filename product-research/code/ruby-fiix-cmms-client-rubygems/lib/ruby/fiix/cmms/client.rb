# frozen_string_literal: true

require_relative "client/version"
require_relative "client/errors"
require_relative "client/configuration"
require_relative "client/auth"
require_relative "client/response"
require_relative "client/api_client"

module Ruby
  module Fiix
    module Cmms
      module Client
        class << self
          attr_accessor :configuration

          def configure
            self.configuration ||= Configuration.new
            yield(configuration)
          end

          def reset_configuration!
            self.configuration = nil
          end
        end
      end
    end
  end
end
