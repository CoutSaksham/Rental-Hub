class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  private def ensure_user_is_admin
    unless current_user.admin?
      flash[:notice] = t("flash.access_denied")
      redirect_to root_path
    end
  end

end
