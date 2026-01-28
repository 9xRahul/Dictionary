import 'package:dictionary_app/data/models/definition_model.dart';

class MeaningModel {
  final String partOfSpeech;
  final List<DefinitionModel> definitions;

  MeaningModel({required this.partOfSpeech, required this.definitions});

  factory MeaningModel.fromJson(Map<String, dynamic> json) {
    return MeaningModel(
      partOfSpeech: json['partOfSpeech'],
      definitions: (json['definitions'] as List)
          .map((d) => DefinitionModel.fromJson(d))
          .toList(),
    );
  }
}
