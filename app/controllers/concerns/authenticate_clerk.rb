# app/controllers/concerns/authenticate_clerk.rb
module AuthenticateClerk
  extend ActiveSupport::Concern

  def authenticate_user!
    puts "request.headers: #{request.headers["Authorization"]}-----"
    token = request.headers["Authorization"]&.split(" ")&.last
    puts "request.headers: token after fetcgh  #{token.present?}-----"
    return render json: { error: "Unauthorized before token fetch" }, status: 401 unless token
    puts "next line  #{token.present?}-----"
    payload = Clerk::TokenVerifier.new(token).verify
    puts "payload is #{payload}----------"
    @current_user = User.find_or_create_by!(clerk_id: payload["sub"]) do |u|
      u.email = payload["email"]
    end
  rescue
    render json: { error: "Unauthorized" }, status: 401
  end

  def current_user
    @current_user
  end
end