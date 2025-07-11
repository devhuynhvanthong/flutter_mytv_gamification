class Urls {
  Urls._privateConstructor();

  static const _pathBasePrefix = "/api/v1/rewards/gami";
  static const generateAuthed = "$_pathBasePrefix/initGameStore";
  static const initGameStore = "$_pathBasePrefix/getMinigameList";
  static const getListMission = "$_pathBasePrefix/getListMissionForUser";
  static const getHistoryBonus = "$_pathBasePrefix/getUserActionHistory";
  static const getListBonus = "$_pathBasePrefix/getListBonus";
  static const spinWheel = "$_pathBasePrefix/spinWheel";
}
