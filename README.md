# README


🗳️ Event Voting App (Rails + React)

A full-stack application that fetches events, allows authenticated users to vote (upvote/downvote), and uses an event-driven architecture for tracking votes.

Backend:-
Ruby on Rails (API-only)(Rails 7.2.3, Ruby 3.1.2)
Rails Event Store
PostgreSQL(psql 18.3)
JWT Authentication via Clerk(2.18.0)

Frontend:-
React (Vite)
Clerk React SDK
Fetch API

Assumptions:-

- Billetto API is having a restriction of givng a data , so I had considered a hard coded sample data stored in data folder and built app on top of it
- A user can view the event, upvte and downvote only when he/she is logged in
- A user can upvote/downvote only once


Architecture Overview:-
React UI → Rails API → Command → Event Store → Projector → Read Models

Key Concepts:-
Events: EventUpvoted, EventDownvoted
Streams: event_<event_id>_votes
Projector: Updates event_vote_counts and event_user_votes


Read Models:-
event_vote_counts → total votes
event_user_votes → user vote state


Authentication:-
Powered by Clerk (JWT-based)
Frontend sends token via:
Authorization: Bearer <token>
Backend verifies JWT and exposes current_user



Backend Setup (Rails API)

git clone <repo>
cd voting_app

bundle install
rails db:create db:migrate
rails server


Environment Variables
CLERK_JWKS_URL=your_jwks_url
CLERK_ISSUER=your_issuer
💻 Frontend Setup (React)
cd voting-ui

npm install
npm run dev


VITE_CLERK_PUBLISHABLE_KEY=your_key



API Endpoints:-
Method	Endpoint	            Description
GET	    /events	                List events
POST	/events/:id/upvote	    Upvote event
POST	/events/:id/downvote	Downvote event





Testing
bundle exec rspec

