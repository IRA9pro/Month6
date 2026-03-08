import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:month6/models/spell/spell_model.dart';

class SpellScreen extends StatefulWidget {
  const SpellScreen({super.key});

  @override
  State<SpellScreen> createState() => _SpellScreenState();
}

class _SpellScreenState extends State<SpellScreen> {
  final spellNotifier = ValueNotifier<List<SpellModel>>([]);

  @override
  void initState() {
    super.initState();
    getSpells();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: spellNotifier,
          builder: (_, spells, __) => ListView.builder(
            itemCount: spells.length,
            itemBuilder: (context, index) {
              final item = spells[index];

              return Card(
                child: ListTile(
                  title: Text(item.spell,
                      style: const TextStyle(fontSize: 22)),
                  subtitle: Text(item.use),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> getSpells() async {
    final dio = Dio();

    final response =
    await dio.get('https://potterapi-fedeperin.vercel.app/en/spells');

    List data = response.data;

    spellNotifier.value =
        data.map((e) => SpellModel.fromJson(e)).toList();
  }
}