class PostsController < ApplicationController
    before_action :authorize!, only: [:create]

    def index 
        posts = Post.all
        render json: posts, status: :ok
    end

    def show
        debugger
        post = current_user.posts.find_by(id: params[:id])
        if post
            render json: post, status: :ok
        else 
            render json: {message: "post not found"}, status: :not_found
        end
    end

    def create 
        post = current_user.posts.build(post_params)
        if post.save
            render json: post, status: :created
        else
            render json: {errors: post.errors.full_messages}, status: :unprocessable_entity
        end
    end

    private

    def post_params
        params.require(:post).permit(:title, :body)   
    end
end
