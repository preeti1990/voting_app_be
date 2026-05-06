class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  include AuthenticateClerk
  allow_browser versions: :modern
  before_action :authenticate_user!
  before_action :current_user

end
