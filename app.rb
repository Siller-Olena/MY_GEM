# app.rb
require 'sinatra'
require 'json'
require 'jwt'

class MyGemAPI < Sinatra::Base
  SECRET_KEY = 'Olena'

  # Login-Endpoint, which returns a JWT upon successful authentication
  post '/api/v1/auth/login' do
    credentials = JSON.parse(request.body.read)
    email = credentials['email']
    password = credentials['password']

    # Here you would normally validate the user's credentials
    if email == 'olena.siller@karazin.ua' && password == 'Siller'
      payload = { user_id: 1, exp: Time.now.to_i + 3600 }
      token = JWT.encode(payload, SECRET_KEY, 'HS256')
      { token: token }.to_json
    else
      status 401
      { error: 'Invalid credentials' }.to_json
    end
  end

  # example of a protected endpoint
  get '/api/v1/protected' do
    token = request.env['HTTP_AUTHORIZATION'].split(' ').last
    begin
      decoded_token = JWT.decode(token, SECRET_KEY, true, algorithm: 'HS256')
      { message: 'This is protected data' }.to_json
    rescue JWT::DecodeError
      status 401
      { error: 'Invalid or expired token' }.to_json
    end
  end

  # PUT: example for updating a user
  put '/api/v1/users/:id' do
    token = request.env['HTTP_AUTHORIZATION']&.split(' ')&.last
    begin
        decoded_token = JWT.decode(token, SECRET_KEY, true, algorithm: 'HS256')
        user_id = decoded_token.first['user_id']
        updated_user_data = JSON.parse(request.body.read)

        # Hier würdest du normalerweise den Benutzer in einer DB aktualisieren.
        { message: "User #{params[:id]} updated", updated_data: updated_user_data }.to_json

    rescue JWT::DecodeError
        status 401
        { error: 'Invalid or expired token' }.to_json
    rescue JSON::ParserError
        status 400
        { error: 'Invalid JSON body' }.to_json
    end
  end

  # DELETE: example for deleting a user
  delete '/api/v1/users/:id' do
    token = request.env['HTTP_AUTHORIZATION']&.split(' ')&.last
    begin
      decoded_token = JWT.decode(token, SECRET_KEY, true, algorithm: 'HS256')
      user_id = decoded_token.first['user_id']
      
      # here you would normally delete the user from a database
      { message: "User #{params[:id]} deleted" }.to_json

    rescue JWT::DecodeError
      status 401
      { error: 'Invalid or expired token' }.to_json
    end
  end
end

# if this file is executed directly, start the Sinatra application
if __FILE__ == $0
  MyGemAPI.run!
end
