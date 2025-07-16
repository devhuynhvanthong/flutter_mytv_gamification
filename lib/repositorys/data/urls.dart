class Urls {
  Urls._privateConstructor();

  static const webViewRules = "https://webappstage.mytv.vn/gamification/the-le-chuong-trinh.html";

  static const _pathBasePrefix = "/api/v1/rewards/gami";
  static const generateAuthed = "$_pathBasePrefix/initGameStore";
  static const initGameStore = "$_pathBasePrefix/getMinigameList";
  static const getListMission = "$_pathBasePrefix/getListMissionForUser";
  static const getHistoryBonus = "$_pathBasePrefix/getUserActionHistory";
  static const getListBonus = "$_pathBasePrefix/getListBonus";
  static const spinWheel = "$_pathBasePrefix/issueReward";
  static const useTurn = "$_pathBasePrefix/useTurn";
  static const getDetailReward = "$_pathBasePrefix/getDetailReward";
}
