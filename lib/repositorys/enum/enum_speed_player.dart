enum EnumSpeedPlayer {
  speed200(2.0, "2.0x"),
  speed150(1.5, "1.5x"),
  speed125(1.25, "1.25x"),
  speed100(1, "1.0x"),
  speed75(0.75, "0.75x");
  final double value;
  final String title;

  const EnumSpeedPlayer(this.value, this.title);
}
