require "rails_helper"

RSpec.describe EventVoteProjector do
  let(:projector) { described_class.new }

  it "increments upvotes" do
    EventVoteCount.create!(event_id: 1, upvotes: 0, downvotes: 0)

    event = EventUpvoted.new(data: { event_id: 1, user_id: 1 })

    projector.call(event)

    record = EventVoteCount.find_by(event_id: 1)
    expect(record.upvotes).to eq(1)
  end

  it "increments downvotes" do
    EventVoteCount.create!(event_id: 1, upvotes: 0, downvotes: 0)

    event = EventDownvoted.new(data: { event_id: 1, user_id: 1 })

    projector.call(event)

    record = EventVoteCount.find_by(event_id: 1)
    expect(record.downvotes).to eq(1)
  end
end