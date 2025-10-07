class PagesController < ApplicationController
  layout -> { turbo_frame_request? ? false : "col_1_1_home" }, only: %i[home]
end
