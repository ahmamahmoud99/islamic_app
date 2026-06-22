class SuraModel {
  final int index;
  final String englishName;
  final String arabicName;
  final int versesCount;
  final List<String> verses;

  const SuraModel({
    required this.index,
    required this.englishName,
    required this.arabicName,
    required this.versesCount,
    required this.verses,
  });
}
