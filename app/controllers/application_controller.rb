class ApplicationController < ActionController::API
    def current_user
        return nil unless decoded_token

        @current_user ||= User.find_by(id: decoded_token["user_id"])
    end

    def authorize!
        render json: { error: "Unauthorized" }, status: :unauthorized unless current_user
    end

    private

    def decoded_token
        auth_header = request.headers['Authorization']
        if auth_header
          token = auth_header.split(' ').last
          begin
            JWT.decode(token, Rails.application.credentials.secret_key_base)[0]
          rescue JWT::DecodeError
            nil
          end
        end
    end    
end
