class Word {
  final int id;
  final String english;
  final String transcription;
  final Map<String, String> translations;
  final String category;

  const Word({
    required this.id,
    required this.english,
    required this.transcription,
    required this.translations,
    required this.category,
  });

  String getTranslation(String languageCode) {
    return translations[languageCode] ?? translations['ru'] ?? english;
  }
}
