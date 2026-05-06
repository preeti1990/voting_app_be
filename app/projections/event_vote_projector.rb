class EventVoteProjector
  def call(event)
    record = EventVoteCount.find_or_create_by(event_id: event.data[:event_id])
    case event
    when EventUpvoted
      record.increment!(:upvotes) if record
    when EventDownvoted
      record.increment!(:downvotes) if record
    end
  end
end