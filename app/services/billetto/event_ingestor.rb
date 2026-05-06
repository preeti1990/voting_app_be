module Billetto
  class EventIngestor
    def initialize(client: Client.new(ENV['BILLETTO_API_KEY']))
      @client = client
    end

    def call
      response = @client.fetch_events

      if true || response.success?
        response['events'].each do |event_data|
          Event.upsert({
            title: event_data['title'],
            description: event_data['description'],
            start_date: event_data['start_time'],
            end_date: event_data['end_time'],
            external_id: event_data['id'],
            location: event_data['venue'],
            metadata: event_data,
          }, unique_by: :external_id)
        end
      else
        Rails.logger.error("Failed to fetch events from Billetto API: #{response.code} - #{response.message}")
      end
    end
  end
end