require "rails_helper"

RSpec.describe VoteForEvent do
  let(:event_store) { Rails.configuration.event_store }
  let(:service) { described_class.new }

  describe "#upvote" do
    it "publishes EventUpvoted" do
      expect(event_store).to receive(:publish).with(
        an_instance_of(EventUpvoted),
        anything
      )

      service.upvote(1, 1)
    end
  end

  describe "#downvote" do
    it "publishes EventDownvoted" do
      expect(event_store).to receive(:publish).with(
        an_instance_of(EventDownvoted),
        anything
      )

      service.downvote(1, 1)
    end
  end
end