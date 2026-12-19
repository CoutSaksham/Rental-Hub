class RootController < ApplicationController

  def yo
    @user = current_user
  end

end