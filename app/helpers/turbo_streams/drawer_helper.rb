# frozen_string_literal: true

module TurboStreams
  module DrawerHelper
    # NOTE: controller: html tag with data-controller="drawer". Allow multiple drawers in the same page"
    #       target: html tag of the actual drawer"
    def drawer_open(controller: nil, target: "drawer-toggle", timeout: 0, **attributes)
      turbo_stream_action_tag(__callee__, controller: controller, target: target, timeout: timeout, **attributes)
    end
    alias drawer_close drawer_open

    def drawer_update(wrapper: "drawer_wrapper", partial:, locals: {}, view_context: ApplicationController.renderer)
      drawer_content = view_context.render(partial: partial, locals: locals)
      drawer = ApplicationController.helpers.drawer(view_context) { drawer_content }

      turbo_stream_action_tag("update", target: wrapper, template: drawer)
    end
  end
end

Turbo::Streams::TagBuilder.prepend(TurboStreams::DrawerHelper)
