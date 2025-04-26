Rails.application.config.middleware.insert_before 0, Rack::Cors do
    allow do
      origins '*'  # yahan '*' se sabko allow hai, tu specific domain bhi de sakta hai
      resource '*',
        headers: :any,
        methods: [:get, :post, :put, :patch, :delete, :options, :head],
        expose: ['Authorization']
    end
  end
  