class VoteForEvent
  def initialize(event_store: Rails.configuration.event_store)
    @event_store = event_store
  end

  def upvote(user_id, event_id)
    publish(EventUpvoted, user_id, event_id)
  end

  def downvote(user_id, event_id)
    publish(EventDownvoted, user_id, event_id)
  end

  private

  def publish(event_class, user_id, event_id)
    @event_store.publish(
        event_class.new(data: { user_id: user_id, event_id: event_id }),
      stream_name: "event_#{event_id}_votes"
    )
  end
end