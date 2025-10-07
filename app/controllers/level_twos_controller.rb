class LevelTwosController < ApplicationController
  # NOTE: in recent versions, Rails does it automatically
  layout -> { turbo_frame_request? ? false : "col_1_1" }

  def index
  end

  def example_1
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
        turbo_stream.update(:wrapper_1, partial: "level_twos/level_two", locals: { id: 1 }),
        turbo_stream.update(:wrapper_2, partial: "level_twos/level_two", locals: { id: 2 })
      ]
      end
    end
  end

  def example_2
    @message = Message.new(message_params)

    respond_to do |format|
      if @message.save
        # if @level_two.save
        format.html { redirect_to @level_two, notice: "Level two was successfully created." }
        format.json { render :show, status: :created, location: @level_two }
        format.turbo_stream do
          render turbo_stream: [
          # turbo_stream.modal_close(controller: options[:modal_controller]),
          turbo_stream.prepend(:messages_wrapper, partial: "level_twos/message", locals: { message: @message }),
          turbo_stream.update(:messages_counter, "[#{Message.all.count}]")
        ]
        end
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @level_two.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    def set_message
      @message = Message.find(params.expect(:id))
    end

    def message_params
      params.require(:message).permit(:body)
    end
end
