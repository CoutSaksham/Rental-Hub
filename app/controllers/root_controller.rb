class RootController < ApplicationController

  def yo
    @user = current_user
    @session_info = session.to_h
  end

end