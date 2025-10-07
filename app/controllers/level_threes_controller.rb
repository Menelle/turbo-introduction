class LevelThreesController < ApplicationController
  # NOTE: in recent versions, Rails does it automatically
  layout -> { turbo_frame_request? ? false : "col_1_1" }

  def index
    @level_threes = LevelThree.all
  end

  def example_1
    render turbo_stream: [
      turbo_stream.drawer_update(
        partial: "level_threes/drawer_content",
        view_context: view_context
      ),
      turbo_stream.drawer_open(target: "drawer-toggle")
    ]
  end


  def example_2
    render turbo_stream: [
      turbo_stream.update_all_counters(
        targets: ".demo_counter",
        template: SecureRandom.hex(2)
      )
      # here we could have used:
      # turbo_stream.update_all(".demo_counter", SecureRandom.hex(2))
    ]
  end
end
