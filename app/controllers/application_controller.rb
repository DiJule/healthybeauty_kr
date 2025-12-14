class ApplicationController < ActionController::Base
  def require_admin
    redirect_to root_path, alert: "Недостатньо прав" unless user_signed_in? && current_user.admin?
  end
end
