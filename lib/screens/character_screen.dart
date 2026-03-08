import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:month6/models/character/character_model.dart';

class CharacterScreen extends StatefulWidget {
  const CharacterScreen({super.key});

  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  final listHarryNotifier = ValueNotifier<List<CharacterModel>>([]);

  @override
  void initState() {
    super.initState();
    getHttp();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Column(
      children: [
        Expanded(
          child: ValueListenableBuilder(
              valueListenable: listHarryNotifier,
              builder: (_, listHarryValue, __) => ListView.builder(
                    itemCount: listHarryValue.length,
                    itemBuilder: (context, index) {
                      final item = listHarryValue[index];
                      return Card(
                        child: SizedBox(
                          height: 200,
                          child: Row(children: [
                            Image.network(item.image),
                            Text(item.fullName, style: TextStyle(fontSize: 20))
                          ]),
                        ),
                      );
                    },
                  )),
        )
      ],
    )));
  }

  Future<List<CharacterModel>> getHttp() async {
    final dio = Dio();
    final response =
        await dio.get('https://potterapi-fedeperin.vercel.app/en/characters');
    List<dynamic> data = response.data;
    List<CharacterModel> list = data.map((e) => CharacterModel.fromJson(e)).toList();
    listHarryNotifier.value = list;
    return list;
  }
}
