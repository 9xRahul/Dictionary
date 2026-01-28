
import 'package:dictionary_app/data/data_sourrce/dictionary_remote_datasource.dart';
import 'package:dictionary_app/domain/entity/word_entity.dart';
import 'package:dictionary_app/domain/repository/dictionary_repos.dart';

import '../mappers/word_mapper.dart';

class DictionaryRepositoryImpl implements DictionaryRepository {
  final DictionaryRemoteDataSource remote;

  DictionaryRepositoryImpl(this.remote);

  @override
  Future<WordEntity> getMeaning(String word) async {
    final model = await remote.getWord(word);
    return WordMapper.toEntity(model);
  }
}
