class DefinitionModel {
  final String definition;
  final String? example;
  final List<String> synonyms;
  final List<String> antonyms;

  DefinitionModel({
    required this.definition,
    this.example,
    required this.synonyms,
    required this.antonyms,
  });

  factory DefinitionModel.fromJson(Map<String, dynamic> json) {
    return DefinitionModel(
      definition: json['definition'],
      example: json['example'],
      synonyms: List<String>.from(json['synonyms'] ?? []),
      antonyms: List<String>.from(json['antonyms'] ?? []),
    );
  }
}
