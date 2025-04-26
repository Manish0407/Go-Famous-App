class Notification < ApplicationRecord
    self.table_name = :notifications

    belongs_to :notificable, polymorphic: true
    belongs_to :user, class_name: "User"
end
