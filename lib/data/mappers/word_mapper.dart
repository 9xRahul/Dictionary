import 'package:dictionary_app/domain/entity/meaning_entity.dart';
import 'package:dictionary_app/domain/entity/word_entity.dart';


import '../models/word_model.dart';

class WordMapper {
  static WordEntity toEntity(WordModel model) {
    return WordEntity(
      word: model.word,
      phonetic: model.phonetic,
      audio: model.audio,
      meanings: model.meanings.map((m) {
        return MeaningEntity(
          partOfSpeech: m.partOfSpeech,
          definitions: m.definitions.map((d) {
            return DefinitionEntity(
              definition: d.definition,
              example: d.example,
              synonyms: d.synonyms,
              antonyms: d.antonyms,
            );
          }).toList(),
        );
      }).toList(),
      sourceUrls: model.sourceUrls,
    );
  }
}
