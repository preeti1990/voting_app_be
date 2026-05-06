class EventsController < ApplicationController
  include AuthenticateClerk

  before_action :authenticate_user!, only: %i[upvote downvote]
  skip_before_action :verify_authenticity_token

  def index
    puts "inside  events controller index action---------"
    events = Event.includes(:event_vote_count)
    render json: events.as_json(include: :event_vote_count)
  end

  def show
  end

  def upvote
    if(already_voted("EventUpvoted", params[:id].to_i))
      puts "already voted is ture-------"
      render json: { message: "You have already voted for this event" }, status: :unprocessable_entity
      return
    end
    
    VoteForEvent.new.upvote(current_user.id, params[:id])
    redirect_to events_path, notice: "You have upvoted the event."
  end

  def downvote
    if(already_voted("EventDownvoted", params[:id].to_i))
      puts "already voted is ture-------"
      render json: { message: "You have already voted for this event" }, status: :unprocessable_entity
      return
    end
    VoteForEvent.new.downvote(current_user.id, params[:id])
    redirect_to events_path, notice: "You have downvoted the event."
  end

  private

  def already_voted(current_event_type, event_id)
    event_store = Rails.configuration.event_store
    events = event_store.read.stream("event_#{params[:id]}_votes").to_a
    events.each do |event|
      return true if(event.event_type == current_event_type && event.data[:user_id] == current_user.id)
    end
    return false
  end
end
