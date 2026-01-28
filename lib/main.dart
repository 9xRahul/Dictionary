import 'package:dictionary_app/core/network/apli_client.dart';
import 'package:dictionary_app/data/data_sourrce/dictionary_remote_datasource.dart';
import 'package:dictionary_app/data/repository/dictionary_repo_impl.dart';
import 'package:dictionary_app/domain/use_caees/get_word.dart';
import 'package:dictionary_app/presentation/provider/dictionary_provider.dart';
import 'package:dictionary_app/presentation/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  // Core
  final apiClient = ApiClient();

  // Data layer
  final remoteDataSource = DictionaryRemoteDataSourceImpl(apiClient);
  final repository = DictionaryRepositoryImpl(remoteDataSource);

  // Domain layer
  final getWordMeaning = GetWordMeaning(repository);

  runApp(MyApp(getWordMeaning));
}

class MyApp extends StatelessWidget {
  final GetWordMeaning getWordMeaning;

  const MyApp(this.getWordMeaning, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => DictionaryProvider(getWordMeaning),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true),
        home: HomePage(),
      ),
    );
  }
}
