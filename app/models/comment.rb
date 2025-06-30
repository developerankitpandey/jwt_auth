class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :post
  belongs_to :parent, class_name: "comment", optional: true
  has_many :replies, class_name: 'comment', foreign_key: "parent_id", dependent: :destroy

  validates :body, presence: true
end
