module Billetto
  class Client
    include HTTParty
    base_uri 'https://billetto-api.herokuapp.com/api/v1'
    

    def initialize(api_key)
      @headers = {
          'Authorization' => "Bearer #{}"
      }
    end

    def fetch_events
      #self.class.get('/events', headers: @headers)
      JSON.parse(File.read(Rails.root.join("app/data/billetto_events.json")))
    end
  end
end
