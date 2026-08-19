class ChallengesController < ApplicationController
  def index
    @challenges = Challenge.all
    # render 'index.html.erb'
    # format -> html, json, txt, turbo_stream
    respond_to do |format|
      format.html { render 'index' }
      format.json { render json: @challenges }
    end
  end

  def show
    @challenge = Challenge.find(params[:id])
    @chats = @challenge.chats.where(user: current_user)
  end
end
