class LevelOnesController < ApplicationController
  # NOTE: in recent versions, Rails does it automatically
  layout -> { turbo_frame_request? ? false : "col_1_1" }

  def index
  end

  def example_1
    @id = params[:id]
  end

  def example_2
    @message = Message.new(message_params)
    @message.save
    @message = Message.new
  end

  private
    def message_params
      params.require(:message).permit(:body)
    end
end
