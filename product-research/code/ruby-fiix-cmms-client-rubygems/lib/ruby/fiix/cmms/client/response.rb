# frozen_string_literal: true

require "json"
require "net/http"

module Ruby
  module Fiix
    module Cmms
      module Client
        class Response
          attr_reader :http_response

          def initialize(http_response)
            @http_response = http_response
          end

          def body
            @body ||= JSON.parse(http_response.body)
          rescue JSON::ParserError
            @body = http_response.body
          end

          def success?
            http_response.is_a?(Net::HTTPSuccess)
          end

          def status
            http_response.code.to_i
          end

          def [](key)
            body[key]
          end

          def to_h
            body.is_a?(Hash) ? body : {}
          end
        end
      end
    end
  end
end
