package vn.htv.mobileb2c.repository.data

enum class CommendAction(val value: String) {
    GAMIFICATION("gamification_channel"),
}

enum class EventType(val value: String) {
    INIT_DATA("init_data"),
    AUTHED_APP("authed_app"),
    AUTHED_GAME("authed_game"),
    MISSION_TELEVISION("mission_television"),
    MISSION_MOVIE("mission_movie"),
    MISSION_BUY_PACKAGE("mission_buy_package"),
    MISSION_EVALUATE("mission_evaluate"),
    CLOSE_GAME("close_game"),
    USER_HASH_CODE("user_hash_code"),
    TOKEN_GAME("token_game"),
    MISSION_EVALUATE_SUCCESS("mission_evaluate_success")
}