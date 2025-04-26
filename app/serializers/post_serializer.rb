class PostSerializer
  include JSONAPI::Serializer
  attributes :id, :title, :description, :user_id, :created_at, :updated_at

  attributes :user_name do |object|
    object.user.full_name
  end

  attributes :files do |object|
    files = []
    if object.files.present?
      object.files.each do |file|
        files << file.blob.url
      end
    end
    files
  end

  attributes :likes do |object|
    object.likes.size
  end

  attributes :current_user_post do |object, params|
    object.user.eql?(params[:current_user])
  end

  attributes :is_liked do |object, params|
    object.likes.pluck(:user_id).include? params[:current_user].id
  end
end
