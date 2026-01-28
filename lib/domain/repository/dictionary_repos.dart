import 'package:dictionary_app/domain/entity/word_entity.dart';

abstract class DictionaryRepository {
  Future<WordEntity> getMeaning(String word);
}
