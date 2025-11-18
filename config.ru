require "rubygems"
require "geminabox"
require "dotenv/load"

Geminabox.data = "./data" # ... or wherever

# Health check middleware - bypass authentication for /up endpoint
class HealthCheck
  def initialize(app)
    @app = app
  end

  def call(env)
    if env['PATH_INFO'] == '/up'
      [200, {'Content-Type' => 'text/plain'}, ['OK']]
    else
      @app.call(env)
    end
  end
end

use HealthCheck

# Basic Authentication
use Rack::Auth::Basic, "Gem Server" do |username, password|
  username == ENV.fetch('GEMSERVER_USERNAME', 'admin') &&
  password == ENV.fetch('GEMSERVER_PASSWORD', 'password')
end

# Use Rack::Protection to prevent XSS and CSRF vulnerability if your geminabox server is open public.
# Rack::Protection requires a session middleware, choose your favorite one such as Rack::Session::Memcache.
# This example uses Rack::Session::Pool for simplicity, but please note that:
# 1) Rack::Session::Pool is not available for multiprocess servers such as unicorn
# 2) Rack::Session::Pool causes memory leak (it does not expire stored `@pool` hash)
use Rack::Session::Pool, expire_after: 1000 # sec
use Rack::Protection

run Geminabox::Server

