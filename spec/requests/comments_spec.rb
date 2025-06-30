require 'rails_helper'

RSpec.describe 'Comments', type: :request do
   LOREM_IPSUM = "lorem ipsume"
   let!(:user) { User.create(email:"ankit@gmail.com", password: "password")}
   let!(:post) { Post.create(title: LOREM_IPSUM, body: LOREM_IPSUM, user_id: user.id)}
   let!(:comment) { Comment.create(body: LOREM_IPSUM, user_id: user.id, post_id: post.id )}

    describe "GET#index" do 
        it "shoud return list of comments" do 
            get "/posts/#{post.id}/comments"
            # debugger
            expect(response).to have_http_status(:ok)
        end
    end
end