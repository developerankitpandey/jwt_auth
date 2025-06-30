require 'rails_helper'

RSpec.describe 'Posts', type: :request do
    POSTS_URL = '/posts'
    LOREM_IPSUM = "lorem ipsume"
    let(:user) { User.create(email:"ankit@gmail.com", password: "password")}
    let!(:existing_post) { Post.create(title: LOREM_IPSUM, body: LOREM_IPSUM, user_id: user.id)}

    let(:token) do
        JWT.encode({ user_id: user.id }, Rails.application.credentials.secret_key_base)
    end       
    # JWT.decode(token, Rails.application.credentials.secret_key_base)[0]

    
    describe "GET#index" do 
        context "when we have users" do 
            it "should return status ok" do 
                get POSTS_URL
                expect(response).to have_http_status(:ok)
            end 
        end
    end
    describe "GET#show" do
        context "when post is available" do 
            let(:headers) { { "Authorization" => "Bearer #{token}", "Content-Type" => "application/json" } }
            # let!(:post) { Post.create(title:"lorem", body:"lorem ipsum", user_id: user.id) }

            it "should return status ok" do 
                get "/posts/#{existing_post.id}", headers: headers
                expect(response).to have_http_status(:ok)
            end
        end
        context "when post is not found" do 
            let(:headers) { { "Authorization" => "Bearer #{token}", "Content-Type" => "application/json" } }

            it "should return 404 status code" do 
                get "/posts/0", headers: headers
                expect(response).to have_http_status(:not_found)
            end
        end
    end
    describe "POST#create"do
        let(:headers) { { "Authorization" => "Bearer #{token}", "Content-Type" => "application/json" } }
        context "when params are correct"do 

            it "should return status success" do
                post POSTS_URL, params: { post: {title: "lorem", body: "lorem ipsum"}}, headers: headers, as: :json
                expect(response).to have_http_status(:created)
            end
        end
        context "when params are invalid" do 
            it "should return unprocessble entity"do 
                post POSTS_URL, params: { post: {title:'', body:''}}, headers: headers, as: :json
                expect(response).to have_http_status(:unprocessable_entity)
            end 
        end 
    end
end
