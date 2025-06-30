require 'rails_helper'

RSpec.describe Post, type: :model do 

    it 'is valid with body and title' do 
        post = Post.new(title: 'title', body: 'lorem ipsum')
        expect(post).to be_valid
    end

    it 'should not valid without body and title' do 
        post = Post.new(title: '', body: '')
        expect(post).not_to be_valid
    end
end