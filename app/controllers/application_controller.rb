class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(
      :sign_up,
      keys: [ :first_name, :last_name, :phone, :address_line, :city,
             :province, :province_id, :postal_code ]
    )

    devise_parameter_sanitizer.permit(
      :account_update,
      keys: [ :first_name, :last_name, :phone, :address_line, :city,
             :province, :province_id, :postal_code ]
    )
  end

  def require_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "Access denied."
    end
  end
end
