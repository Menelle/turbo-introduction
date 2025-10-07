module TurboStreams::CounterHelper
  def update_all_counters(targets:, template:)
    turbo_stream_action_tag(:update, targets: targets, template: template)
  end
end

Turbo::Streams::TagBuilder.prepend(TurboStreams::CounterHelper)
