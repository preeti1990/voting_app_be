module Clerk
  class TokenVerifier
    def initialize(token)
      @token = token
    end
    JWKS_URL = "https://cool-cat-29.clerk.accounts.dev/.well-known/jwks.json"

    def verify
     payload, = JWT.decode(
        @token,
        nil,
        true,
        algorithms: ["RS256"],
        jwks: jwks_loader
      )
      payload    rescue JWT::DecodeError => e
    end

    private

    def jwks_loader
      lambda do |_options|
        { keys: cached_jwks["keys"] }
      end
    end

    def cached_jwks
      Rails.cache.fetch("clerk_jwks", expires_in: 1.hour) do
        fetch_jwks
      end
    end

    def fetch_jwks
      uri = URI(JWKS_URL)
      response = Net::HTTP.get_response(uri)

      raise "JWKS fetch failed #{response.inspect}" unless response.is_a?(Net::HTTPSuccess)

      JSON.parse(response.body)
    end

  end
end