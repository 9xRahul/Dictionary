import 'package:dictionary_app/domain/entity/meaning_entity.dart';
import 'package:dictionary_app/domain/entity/word_entity.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:just_audio/just_audio.dart';

import '../provider/dictionary_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();
  final AudioPlayer player = AudioPlayer();

  @override
  void dispose() {
    controller.dispose();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DictionaryProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Dictionary App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _searchBar(provider),
            const SizedBox(height: 16),

            if (provider.isLoading) const CircularProgressIndicator(),

            if (provider.error != null)
              Text(provider.error!, style: const TextStyle(color: Colors.red)),

            if (provider.wordEntity != null)
              Expanded(child: _wordDetails(provider.wordEntity!)),
          ],
        ),
      ),
    );
  }

  Widget _searchBar(DictionaryProvider provider) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: (value) {
              context.read<DictionaryProvider>().onTextChanged(value);
            },
            decoration: const InputDecoration(
              hintText: 'Enter a word',
              border: OutlineInputBorder(),
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () {
            final word = controller.text.trim();
            if (word.isNotEmpty) {
              provider.search(word);
            }
          },
          child: const Text('Search'),
        ),
      ],
    );
  }

  Widget _wordDetails(WordEntity word) {
    return ListView(
      children: [
        Row(
          children: [
            Text(
              word.word,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 10),
            if (word.audio.isNotEmpty)
              StreamBuilder<PlayerState>(
                stream: player.playerStateStream,
                builder: (context, snapshot) {
                  final state = snapshot.data;
                  final isLoading =
                      state?.processingState == ProcessingState.loading ||
                      state?.processingState == ProcessingState.buffering;

                  if (isLoading) {
                    return const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  }

                  return IconButton(
                    icon: const Icon(Icons.volume_up),
                    onPressed: () async {
                      try {
                        await player.setUrl(word.audio);
                        await player.play();
                      } catch (_) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Failed to play audio')),
                        );
                      }
                    },
                  );
                },
              ),
          ],
        ),
        

        if (word.phonetic.isNotEmpty)
          Text(word.phonetic, style: const TextStyle(color: Colors.grey)),

        const SizedBox(height: 16),

        ...word.meanings.map(_meaningSection).toList(),

        const SizedBox(height: 16),

        if (word.sourceUrls.isNotEmpty) _sourcesSection(word.sourceUrls),
      ],
    );
  }

  Widget _meaningSection(MeaningEntity meaning) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          meaning.partOfSpeech,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 6),

        ...meaning.definitions.map(_definitionTile).toList(),

        const SizedBox(height: 12),
      ],
    );
  }

  Widget _definitionTile(DefinitionEntity def) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("• ${def.definition}"),

          if (def.example != null)
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 4),
              child: Text(
                'Example: "${def.example}"',
                style: const TextStyle(color: Colors.grey),
              ),
            ),

          if (def.synonyms.isNotEmpty)
            Text("Synonyms: ${def.synonyms.join(', ')}"),

          if (def.antonyms.isNotEmpty)
            Text("Antonyms: ${def.antonyms.join(', ')}"),
        ],
      ),
    );
  }

  Widget _sourcesSection(List<String> sources) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Sources', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        ...sources.map(
          (s) => Text(s, style: const TextStyle(color: Colors.blue)),
        ),
      ],
    );
  }
}
