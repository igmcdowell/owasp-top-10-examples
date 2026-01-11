helpers do
  def current_user
    @current_user ||= User.find(session[:user_id]) if session[:user_id]
  end
end

get '/' do
  @notes = current_user.notes if current_user
  erb :index
end

get '/notes/:id' do |id|
  halt 401, 'Unauthorized' unless current_user
  @note = current_user.notes.find(id)
  erb :note
end

post '/login' do
  user = User.find_by(username: params[:username], password: params[:password])
  session[:user_id] = user.id if user
  redirect '/'
end

get '/logout' do
  session.clear
  redirect '/'
end
