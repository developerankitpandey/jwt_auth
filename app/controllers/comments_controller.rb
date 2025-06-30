class CommentsController < ApplicationController
    # before_action :authorize!, only: [:create]
    before_action :find_post, only: [:show, :index, :create]

    def index 
      debugger
        comments = @post.comments
        debugger
        render json: comments, status: :ok
    end

    # def show
    #   comment = @post.comments.find_by(id: params[:id])
    #   if comment
    #     render json: comment
    #   else 
    #     render json: {message: "comment not found"}, status: :not_found
    #   end   
    # end
    
    def create
      post = Post.find_by(id: params[:post_id])
      
      return  render json: { error: "post not found" }  unless post

      comment = post&.comments.build(comment_params)
      comment.user = current_user
      if comment.save
        render json: comment, status: :created
      else 
        render json: { errors: comment.errors.full_messages }, status: :unprocessible_entity
      end
    end

    private

    def comment_params
        params.require(:comment).permit(:body, :post_id, :user_id)
    end

    def find_post
      @post = Post.find_by(id: params[:post_id])
    end
end
