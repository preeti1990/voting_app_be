require Rails.root.join("app/projections/event_vote_projector")

PROJECTOR = EventVoteProjector.new

Rails.application.config.to_prepare do
  event_store = Rails.configuration.event_store

  #event_store.unsubscribe(PROJECTOR)

  event_store.subscribe(
    PROJECTOR,
    to: [EventUpvoted, EventDownvoted]
  )
end