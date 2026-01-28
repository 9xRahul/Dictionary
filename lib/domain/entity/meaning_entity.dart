class MeaningEntity {
  final String partOfSpeech;
  final List<DefinitionEntity> definitions;

  MeaningEntity({required this.partOfSpeech, required this.definitions});
}

class DefinitionEntity {
  final String definition;
  final String? example;
  final List<String> synonyms;
  final List<String> antonyms;

  DefinitionEntity({
    required this.definition,
    this.example,
    required this.synonyms,
    required this.antonyms,
  });
}
