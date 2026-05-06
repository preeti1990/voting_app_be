# config/initializers/cors.rb
Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins "http://localhost:5174"

    resource "*",
      headers: :any,
      methods: [:get, :post, :options]
  end
end