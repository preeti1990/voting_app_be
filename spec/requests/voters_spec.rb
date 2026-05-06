require "rails_helper"
require "ostruct"

event_store = Rails.configuration.event_store

RSpec.describe "Votes API", type: :request do
  let(:event) { Event.create!(title: "Test Event", external_id: "evt_1") }
  let(:user_id) { 1 }
  let(:token) { "eyJhbGciOiJSUzI1NiIsImNhdCI6ImNsX0I3ZDRQRDExMUFBQSIsImtpZCI6Imluc18zRElNQndSWFZsSGJJRk1FVTJaVlBhTDA4ZHAiLCJ0eXAiOiJKV1QifQ.eyJhenAiOiJodHRwOi8vbG9jYWxob3N0OjUxNzQiLCJleHAiOjE3Nzc5ODI5NTYsImZ2YSI6WzI2MywtMV0sImlhdCI6MTc3Nzk4Mjg5NiwiaXNzIjoiaHR0cHM6Ly9jb29sLWNhdC0yOS5jbGVyay5hY2NvdW50cy5kZXYiLCJuYmYiOjE3Nzc5ODI4ODYsInNpZCI6InNlc3NfM0RJUU9ScURUQlVMTFY3SUQ4UmpQenVvZVhIIiwic3RzIjoiYWN0aXZlIiwic3ViIjoidXNlcl8zRElRT1Y4MFRMNnMyYmdFWnZxb3pZak1lZVQiLCJ2IjoyfQ.JXPpt9ryCi_c8FJANHzWsJRsfBqmSJYs8WLJB5rTjuWMsqhQnDdwz7jd8j-7PnqiBN5j6cJdxFFhOAwU0Lsc7KR2UV2hhhll7jZW8dyYwd-eozpKQONrIf7AUWfsOvkszx7oJXQzuioQaYEZOFe80AAN9orN9SXGyhvsSWl-5Tyzt_Zx6_ZnUUs7BKHdYr02Jk4ZiQ9xc8SR7qZEgNo7n3d3KSMeOX_FmoOjIZH8Teeqp_YECMHOTpfP1FFQGsQu9RAltjrPPny5yLDAxJ8UJ0_tudjnRErgAa9f-INT2wt7WMCxn0ORLAsKFop7PNmiM0AYA4wyFaBvMLAeAnbzzQ" }

  before do
    allow_any_instance_of(ApplicationController)
      .to receive(:authenticate_user!)
      .and_return(true)

    allow_any_instance_of(ApplicationController)
      .to receive(:current_user)
      .and_return(double(id: user_id))
  end

  describe "POST upvote" do
    it "creates an upvote event" do
      expect {
        post "/events/#{event.id}/upvote",
          headers: { "Authorization" => "Bearer #{token}" }
      }.to change {
        #RubyEventStore::ActiveRecord::Event.count
       event_store.read.stream("event_#{event.id}_votes").to_a.count

      }.by(1)

      expect(response).to have_http_status(:found)
    end

    it "prevents duplicate vote" do
      # first vote
      post "/events/#{event.id}/upvote",
        headers: { "Authorization" => "Bearer #{token}" }

      # second vote
      post "/events/#{event.id}/upvote",
        headers: { "Authorization" => "Bearer #{token}" }

      expect(response).to have_http_status(:unprocessable_content)

      body = JSON.parse(response.body)
      expect(body["message"]).to eq("You have already voted for this event")
    end
  end

  describe "POST downvote" do
    it "creates an downvote event" do
      expect {
        post "/events/#{event.id}/downvote",
          headers: { "Authorization" => "Bearer #{token}" }
      }.to change {
        event_store.read.stream("event_#{event.id}_votes").to_a.count
      }.by(1)

      expect(response).to have_http_status(:found)
    end

    it "prevents duplicate vote" do
      # first vote
      post "/events/#{event.id}/downvote",
        headers: { "Authorization" => "Bearer #{token}" }

      # second vote
      post "/events/#{event.id}/downvote",
        headers: { "Authorization" => "Bearer #{token}" }

      expect(response).to have_http_status(:unprocessable_content)

      body = JSON.parse(response.body)
      expect(body["message"]).to eq("You have already voted for this event")
    end
  end
end