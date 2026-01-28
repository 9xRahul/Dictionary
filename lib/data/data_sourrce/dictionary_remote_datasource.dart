
import 'package:dictionary_app/core/network/apli_client.dart';

import '../models/word_model.dart';

abstract class DictionaryRemoteDataSource {
  Future<WordModel> getWord(String word);
}

class DictionaryRemoteDataSourceImpl implements DictionaryRemoteDataSource {
  final ApiClient client;

  DictionaryRemoteDataSourceImpl(this.client);

  @override
  Future<WordModel> getWord(String word) async {
    final url = 'https://api.dictionaryapi.dev/api/v2/entries/en/$word';

    final response = await client.get(url); // JSON List
    final jsonMap = response[0]; // First item

    return WordModel.fromJson(jsonMap); // ✅ Model only
  }
}
