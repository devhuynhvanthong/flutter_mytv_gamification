enum EnumLikeStatusVod {
  like("1"),
  dislike("0"),
  noStatus("-1");

  final String value;
  const EnumLikeStatusVod(this.value);
}