# frozen_string_literal: true

require "net/http"
require "uri"
require "json"

module Ruby
  module Fiix
    module Cmms
      module Client
        class ApiClient
          OPERATIONS = {
            create: "AddRequest",
            find: "FindRequest",
            find_by_id: "FindByIdRequest",
            update: "ChangeRequest",
            delete: "RemoveRequest",
            rpc: "RpcRequest",
            batch: "BatchRequest"
          }.freeze

          DEFAULT_CLIENT_VERSION = { "clientVersion" => { "major" => 2, "minor" => 8, "patch" => 1 } }.freeze

          def initialize(subdomain: nil, api_key: nil, access_key: nil, api_secret: nil)
            config = Client.configuration
            @subdomain  = subdomain  || config&.subdomain
            @api_key    = api_key    || config&.api_key
            @access_key = access_key || config&.access_key
            @api_secret = api_secret || config&.api_secret

            validate_credentials!

            @base_url    = Auth.base_url(@subdomain, @api_key, @access_key)
            @signature   = Auth.sign(@api_secret, @base_url)
            @uri         = URI.parse(@base_url)

            @upload_url  = Auth.upload_url(@subdomain, @api_key, @access_key)
            @upload_sig  = Auth.sign(@api_secret, @upload_url)
            @upload_uri  = URI.parse(@upload_url)
          end

          OPERATIONS.each do |method_name, request_type|
            define_method(method_name) do |context|
              payload = { "_maCn" => request_type }
                .merge(DEFAULT_CLIENT_VERSION)
                .merge(normalize_context(context))
              request(payload)
            end
          end

          def upload_file(source_info:, source_id:, file:, field_name: "file_part_1")
            description = {
              "sourceInfo" => source_info.to_s,
              "sourceIdString" => source_id.to_s,
              "fieldName" => field_name.to_s
            }

            upload_request(descriptions: [description], files: { field_name.to_s => file })
          end

          private

          def validate_credentials!
            Configuration.new(
              subdomain: @subdomain,
              api_key: @api_key,
              access_key: @access_key,
              api_secret: @api_secret
            ).validate!
          end

          def normalize_context(context)
            context.transform_keys(&:to_s)
          end

          def request(payload)
            http = build_http
            req = Net::HTTP::Post.new(@uri.request_uri)
            req["Authorization"] = @signature
            req["Content-Type"] = "text/plain;charset=utf-8"
            req.body = JSON.generate(payload)

            Response.new(http.request(req))
          rescue Errno::ECONNREFUSED, Errno::EHOSTUNREACH, SocketError => e
            raise ConnectionError, "Failed to connect to Fiix API: #{e.message}"
          end

          def upload_request(descriptions:, files:)
            boundary = "----RubyFiixCmms#{SecureRandom.hex(16)}"
            body = build_upload_body(descriptions, files, boundary)

            http = build_http(@upload_uri)
            req = Net::HTTP::Post.new(@upload_uri.request_uri)
            req["Authorization"] = @upload_sig
            req["Content-Type"] = "multipart/form-data; boundary=#{boundary}"
            req.body = body

            Response.new(http.request(req))
          rescue Errno::ECONNREFUSED, Errno::EHOSTUNREACH, SocketError => e
            raise ConnectionError, "Failed to connect to Fiix API: #{e.message}"
          end

          def build_http(uri = @uri)
            http = Net::HTTP.new(uri.host, uri.port)
            http.use_ssl = true
            http
          end

          def build_upload_body(descriptions, files, boundary)
            parts = []

            parts << "--#{boundary}\r\n" \
                     "Content-Disposition: form-data; name=\"descriptions\"\r\n" \
                     "Content-Type: application/json\r\n\r\n" \
                     "#{JSON.generate(descriptions)}\r\n"

            files.each do |field_name, file|
              filename = file.respond_to?(:path) ? File.basename(file.path) : "upload"
              file_content = file.respond_to?(:read) ? file.read : file
              parts << "--#{boundary}\r\n" \
                       "Content-Disposition: form-data; name=\"#{field_name}\"; filename=\"#{filename}\"\r\n" \
                       "Content-Type: application/octet-stream\r\n\r\n" \
                       "#{file_content}\r\n"
            end

            parts << "--#{boundary}--\r\n"
            parts.join
          end
        end
      end
    end
  end
end
