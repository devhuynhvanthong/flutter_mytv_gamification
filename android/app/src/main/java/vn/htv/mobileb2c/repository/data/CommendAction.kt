package vn.htv.mobileb2c.repository.data

enum class KeyNativeView(val value: String) {
    CHANNEL_VIDEO_VIEW("channel_video_view"),
    VOD_VIDEO_VIEW("vod_video_view"),
}

enum class CommendAction(val value: String) {
    CHANNEL_PLAY("channel_play"),
    VOD_PLAY("vod_play")
}

enum class EventType(val value: String) {
    INIT_PLAYER("init_player"),
    INIT_PLAYERS("init_players"),
    PLAY("play"),
    PLAYING_STATUS("playing_status"),
    PAUSE("pause"),
    DESTROY("destroy"),
    STOP("stop"),
    ACTION("action"),
    VIDEO_URL("video_url"),
    VIDEO_URLS("video_urls"),
    CLEAR_MEDIA_LIST("is_clear_media_list"),
    PIP("pip"),
    SEEK_TO("seek_to"),
    SEEK_PREVIOUS("seek_previous"),
    SEEK_NEXT("seek_next"),
    GET_DURATION("get_duration"),
    GET_CURRENT_POSITION("get_current_position"),
    SET_SPEED_PLAYER("set_speed_player"),

}