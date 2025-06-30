class AuthController < ApplicationController

    def register 
        user = User.new(user_params)
        if user.save
            token = encode_token(user.id)
            render json: { user: user, token: token }, status: :created
        else 
            render json: { errors: user&.errors_full_messages }, status: :unprocessable_entity
        end
    end

    def login
        user = User.find_by(email: user_params[:email])
        debugger
        if user&.authenticate(user_params[:password])
            debugger
            token = encode_token(user.id)
            render json: { user: user, token: token}
        else 
            render json: { error: 'Invalid email or password' }, status: :unauthorized
        end
    end

    private

    def user_params
        params.require(:user).permit(:name, :email, :password, :password_confirmation)
    end

    def encode_token(user_id)
        JWT.encode({ user_id: user_id}, Rails.application.credentials.secret_key_base )
    end
end
