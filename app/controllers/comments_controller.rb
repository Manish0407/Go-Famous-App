class CommentsController < ApplicationController
    skip_before_action :verify_authenticity_token
    before_action :authorize_request
    # before_action :get_commentable, only: :create

    def create
        # @commentable.comments.new(comment_params.merge(user_id: @current_user.id))
        comment = @current_user.comments.new(comment_params)
        if comment.save
            render json: {data: comment}
        else
            render json: {message: comment.errors}
        end
    end

    private

    def comment_params
        params.require(:comment).permit(:content, :commentable_id, :commentable_type)
    end

    # def get_commentable
    #     @commentable = comment_params[:commentable_type].find(comment_params[:commentable_id])
    # end
end

