class RootController < ApplicationController
  def dashboard
    @user = current_user
    @session_info = session.to_h
  end
end