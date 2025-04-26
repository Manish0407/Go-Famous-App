class Like < ApplicationRecord
	self.table_name = :likes

    belongs_to :likeable, polymorphic: true
    belongs_to :user, class_name: 'User'

    has_many :notifications, as: :notificable, class_name: "Notification", dependent: :destroy

    after_create :create_notification

    private

    def create_notification
        self.notifications.create(title: "Someone liked your post", content: "#{user.full_name} liked your post", user_id: likeable.user_id)
    end
end
