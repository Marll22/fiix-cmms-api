# frozen_string_literal: true

require "openssl"

module Ruby
  module Fiix
    module Cmms
      module Client
        module Auth
          module_function

          def base_url(subdomain, api_key, access_key)
            "https://#{subdomain}.macmms.com/api/" \
              "?service=cmms&appKey=#{api_key}&accessKey=#{access_key}" \
              "&signatureMethod=HmacSHA256&signatureVersion=1"
          end

          def upload_url(subdomain, api_key, access_key)
            "https://#{subdomain}.macmms.com/api/upload" \
              "?action=uploadFile&appKey=#{api_key}&accessKey=#{access_key}" \
              "&signatureMethod=HmacSHA256&signatureVersion=1"
          end

          def sign(api_secret, url)
            message = url.sub("https://", "")
            OpenSSL::HMAC.hexdigest("SHA256", api_secret, message)
          end
        end
      end
    end
  end
end
