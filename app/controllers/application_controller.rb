class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  before_action :set_active_storage_url_options
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  def record_not_found(exception)
    render json: { error: 'Record not found', message: exception.message }, status: :not_found
  end


  def set_active_storage_url_options
    ActiveStorage::Current.url_options = {
      host: request.base_url
    }
  end

  def authorize_request
    header = request.headers["Authorization"] || request.headers['token']
    header = header.split(' ').last if header
    begin
      @decoded = JsonWebToken.decode(header)
      @current_user = User.find(@decoded[:user_id])
    rescue ActiveRecord::RecordNotFound => e
      render json: { errors: e.message }, status: :unauthorized
    rescue JWT::DecodeError => e
      render json: { errors: e.message }, status: :unauthorized
    end
  end

  def format_activerecord_errors(errors)
    result = []
    errors.each do |attribute, error|
      result << { attribute => error }
    end
    result
  end
end
