class SyncEventsJob < ApplicationJob
  queue_as :default

  def perform
    Billetto.EventIngestor.new.call
  end
end
