enum EnumDateFormat {
  channelSchedule("yyyy-MM-dd"),
  channelScheduleItemDay("MM/dd/yyyy"),
  channelScheduleItemTime("HH:mm");

  final String value;
  const EnumDateFormat(this.value);
}