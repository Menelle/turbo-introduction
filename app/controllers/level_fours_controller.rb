class LevelFoursController < ApplicationController
  # NOTE: in recent versions, Rails does it automatically
  layout -> { turbo_frame_request? ? false : "col_1_1" }

  def index
  end

  private
    def message_params
      params.require(:message).permit(:body)
    end
end
