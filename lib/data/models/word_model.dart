import 'package:dictionary_app/data/models/meaning_model.dart';

class WordModel {
  final String word;
  final String phonetic;
  final String audio;
  final List<MeaningModel> meanings;
  final List<String> sourceUrls;

  WordModel({
    required this.word,
    required this.phonetic,
    required this.audio,
    required this.meanings,
    required this.sourceUrls,
  });

  factory WordModel.fromJson(Map<String, dynamic> json) {
    final phonetics = json['phonetics'] as List;
    String audioUrl = '';

    for (var p in phonetics) {
      if ((p['audio'] ?? '').toString().isNotEmpty) {
        audioUrl = p['audio'];
        break;
      }
    }

    return WordModel(
      word: json['word'],
      phonetic: json['phonetic'] ?? '',
      audio: audioUrl,
      meanings: (json['meanings'] as List)
          .map((m) => MeaningModel.fromJson(m))
          .toList(),
      sourceUrls: List<String>.from(json['sourceUrls'] ?? []),
    );
  }
}
