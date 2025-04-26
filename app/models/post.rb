class Post < ApplicationRecord
    self.table_name = :posts

    belongs_to :user, class_name: 'User'
    has_many :likes, as: :likeable, class_name: 'Like', dependent: :destroy
    has_many :comments, as: :commentable, class_name: "Comment", dependent: :destroy

    validates :title, :description, presence: true

    has_many_attached :files
end
