import 'package:dictionary_app/domain/entity/meaning_entity.dart';

class WordEntity {
  final String word;
  final String phonetic;
  final String audio;
  final List<MeaningEntity> meanings;
  final List<String> sourceUrls;

  WordEntity({
    required this.word,
    required this.phonetic,
    required this.audio,
    required this.meanings,
    required this.sourceUrls,
  });
}
