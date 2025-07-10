enum QueryNativeView {
  channelPlayerView("channel_video_view"),
  vodPlayerView("vod_video_view");

  final String value;
  const QueryNativeView(this.value);
}

enum QueryNativeAction {
  channelPlay("channel_play"),
  vodPlay("vod_play");

  final String value;
  const QueryNativeAction(this.value);
}

class QueryNativeEventType {

  QueryNativeEventType._privateConstructor();

  static const String initPlayer = "init_player";
  static const String initPlayers = "init_players";
  static const String videoUrls = "video_urls";
  static const String clearMediaList = "is_clear_media_list";
  static const String play = "play";
  static const String seekTo = "seek_to";
  static const String seekPrevious = "seek_previous";
  static const String seekNext = "seek_next";
  static const String pause = "pause";
  static const String destroy = "destroy";
  static const String stop = "stop";
  static const String action = "action";
  static const String pipMode = "pip";
  static const String videoUrl = "video_url";
  static const String playingStatus = "playing_status";
  static const String getDuration = "get_duration";
  static const String getCurrentPosition = "get_current_position";
  static const String setSpeedPlayer = "set_speed_player";
}