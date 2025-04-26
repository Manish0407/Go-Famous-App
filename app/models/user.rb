class User < ApplicationRecord
	self.table_name = :users
	has_secure_password

	has_many :posts, class_name: 'Post', dependent: :destroy
	has_many :likes, class_name: "Like", dependent: :destroy
	has_many :notifications, class_name: "Notification", dependent: :destroy
	has_many :comments, class_name: "Comment", dependent: :destroy
	
	validates :email, :first_name, :last_name, presence: true

	before_create :set_full_name
	before_create :set_defalut_age

	def set_full_name
		self.full_name = "#{first_name} #{last_name}"
	end

	def set_defalut_age
		self.age ||= 18
	end
end
