class UsersController < ApplicationController
	skip_before_action :verify_authenticity_token
	before_action :authorize_request, except: :create

	def create
		user = User.new(user_params)
		if user.save
			render json: { user: user }
		else
			render json: {message: "User not created"}
		end
	end

	def index
		users = User.all
		render json: { users: users }
	end
	
	def show
		user = User.find(params[:id])
		render json: { user: user }
	end

	def update
		if params[:id].to_i == @current_user.id
			user = @current_user
			if user.update(user_params)
				render json: { user: user, message: "User update successfully" }
			else
				render json: { message: "User not update" }
			end
		else
			render json: { message: "You are not authorized for this!"}, status: :unauthorized
		end
	end

	def destroy
		user = User.find(params[:id])
		if user.destroy
			render json: { message: "User has been deleted successsfully" }
		else
			render json: { message: "User not deleted" }
		end
	end

	private

	def user_params
		params.require(:user).permit(:first_name, :last_name, :email, :age, :password)
	end
end
