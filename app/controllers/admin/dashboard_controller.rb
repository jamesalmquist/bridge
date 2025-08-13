class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_admin!

  def index; end

  private

  def ensure_admin!
    # Simple admin check - customize based on your needs
    return if current_user&.email&.end_with?('@admin.com')

    redirect_to root_path, alert: 'Access denied. Admin only.'
  end
end
