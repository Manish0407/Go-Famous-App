class LikesController < ApplicationController
    skip_before_action :verify_authenticity_token
    before_action :authorize_request

    def create
        if already_liked.try(:destroy)
            render json: { message: 'Unlike Successfully' }, status: :ok
        else  
            like = get_likeable.likes.build(user_id: @current_user.id)
            if like.save
                render json: {data: like, message: "You liked"}
            else
                render json: {message: "Something went wrong"}
            end
        end
    end

    private

    def get_likeable_type
        case like_params[:likeable_type]
        when 'post'
            return Post
        else
            return render json: { message: "Wrong likeable type"}
        end
    end

    def get_likeable
        get_likeable_type.find(like_params[:likeable_id])
    end

    def already_liked
        get_likeable.likes.find_by(user_id: @current_user.id)
    end

    def like_params
        params.require(:data).permit(:likeable_id, :likeable_type)
    end
end