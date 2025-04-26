class PostsController < ApplicationController
    skip_before_action :verify_authenticity_token
    before_action :authorize_request

    def create
        post = @current_user.posts.new(post_params)
        if post.save
            render json: PostSerializer.new(post, params: {current_user: @current_user}, meta: {message: "Post has been created successfully"}), status: :created
        else
            render json: {errors: format_activerecord_errors(post.errors)}, status: :unprocessable_entity
        end
    end

    def index
        posts = Post.all.order(created_at: :desc)
        render json: PostSerializer.new(posts, params: {current_user: @current_user}), status: :ok
    end

    def get_all_posts
        posts = Post.all
        render json: PostSerializer.new(posts, params: {current_user: @current_user}), status: :ok
    end

    def show
        post = Post.find(params[:id])
        render json: PostSerializer.new(post, params: {current_user: @current_user}, meta: {message: "Post loaded"}), status: :ok
    end

    def update
        post = @current_user.posts.find(params[:id])
        if post.update(post_params)
            render json: {data: post, params: {current_user: @current_user}, message: "Post update successfully"}
        else
            render json: { message: "Something went wrong"}
        end
    end

    def destroy
        post = @current_user.posts.find(params[:id])
        if post.destroy
            render json: {message: "Post deleted successfully."}, status: :ok
        else
            render json: {message: "Something went wrong."}, status: :unprocessable_entity
        end
    end

    def check_notifications
        notifications = @current_user.notifications
        notifications.update_all(is_read: true)
        render json: {data: notifications}
    end

    private

	def post_params
		params.require(:post).permit(:title, :description, files: [])
	end

    def current_user_post(post)
        post.user.eql?(@current_user)
    end
end
