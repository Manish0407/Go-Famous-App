class Comment < ApplicationRecord
    self.table_name = :comments

    belongs_to :user, class_name: "User"
    belongs_to :commentable, polymorphic: true
    has_many :replies, as: :commentable, class_name: "Comment", dependent: :destroy

    validates :content, presence: true

    # def user
    #     User.find(self.user_id)
    # end
end
