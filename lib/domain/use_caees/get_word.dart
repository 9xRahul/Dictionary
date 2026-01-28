import 'package:dictionary_app/domain/entity/word_entity.dart';
import 'package:dictionary_app/domain/repository/dictionary_repos.dart';

class GetWordMeaning {
  final DictionaryRepository repository;

  GetWordMeaning(this.repository);

  Future<WordEntity> call(String word) {
    return repository.getMeaning(word);
  }
}
