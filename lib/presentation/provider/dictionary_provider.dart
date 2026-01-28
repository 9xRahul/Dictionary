import 'dart:async';
import 'package:dictionary_app/domain/entity/word_entity.dart';
import 'package:dictionary_app/domain/use_caees/get_word.dart';
import 'package:flutter/material.dart';

class DictionaryProvider extends ChangeNotifier {
  final GetWordMeaning getWordMeaning;

  DictionaryProvider(this.getWordMeaning);

  WordEntity? wordEntity;
  bool isLoading = false;
  String? error;

  Timer? _debounce;

  void onTextChanged(String word) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (word.trim().isNotEmpty) {
        search(word.trim());
      } else {
        wordEntity = null;
        error = null;
        notifyListeners();
      }
    });
  }

  Future<void> search(String word) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      wordEntity = await getWordMeaning(word);
    } catch (e) {
      error = 'Word not found';
      wordEntity = null;
    }

    isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
