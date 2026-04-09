import 'package:flutter/material.dart';
import '../data/words_data.dart';
import '../l10n/app_localizations.dart';
import '../models/word.dart';
import '../services/progress_service.dart';
import '../services/tts_service.dart';

class StatsScreen extends StatefulWidget {
  final ProgressService progressService;

  const StatsScreen({super.key, required this.progressService});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  final TtsService _tts = TtsService();
  late Map<int, WordProgress> _progress;
  late String _langCode;
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _progress = widget.progressService.loadProgress();
    _langCode = widget.progressService.selectedLanguage;
  }

  @override
  void dispose() {
    _tts.dispose();
    super.dispose();
  }

  List<String> get _categories {
    return wordsList.map((w) => w.category).toSet().toList();
  }

  List<Word> get _filteredWords {
    if (_selectedCategory == null) return wordsList;
    return wordsList.where((w) => w.category == _selectedCategory).toList();
  }

  Color _boxColor(int box) {
    switch (box) {
      case 0:
        return Colors.grey;
      case 1:
        return Colors.red;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.lightGreen;
      case 4:
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(widget.progressService.selectedLanguage).allWords),
      ),
      body: Column(
        children: [
          // Category filter
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: FilterChip(
                    label: Text(AppLocalizations.of(widget.progressService.selectedLanguage).allWords),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ..._categories.map(
                  (cat) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: FilterChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = cat),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredWords.length,
              itemBuilder: (context, index) {
                final word = _filteredWords[index];
                final wp = widget.progressService
                    .getWordProgress(_progress, word.id);
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _boxColor(wp.box),
                    child: Text(
                      '${wp.box}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    word.english,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle: Text(
                    '${word.transcription}  —  ${word.getTranslation(_langCode)}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.volume_up),
                    onPressed: () => _tts.speak(word.english),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
