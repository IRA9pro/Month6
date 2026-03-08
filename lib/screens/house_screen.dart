import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:month6/models/house/house_model.dart';

class HouseScreen extends StatefulWidget {
  const HouseScreen({super.key});

  @override
  State<HouseScreen> createState() => _HouseScreenState();
}

class _HouseScreenState extends State<HouseScreen> {
  final houseNotifier = ValueNotifier<List<HouseModel>>([]);

  @override
  void initState() {
    super.initState();
    getHouses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: houseNotifier,
          builder: (_, houses, __) => ListView.builder(
            itemCount: houses.length,
            itemBuilder: (context, index) {
              final item = houses[index];

              return Card(
                child: ListTile(
                  title: Text("${item.emoji} ${item.house}",
                      style: const TextStyle(fontSize: 22)),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Founder: ${item.founder}"),
                      Text("Animal: ${item.animal}"),
                      Text("Colors: ${item.colors.join(", ")}"),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> getHouses() async {
    final dio = Dio();

    final response =
    await dio.get('https://potterapi-fedeperin.vercel.app/en/houses');

    List data = response.data;

    houseNotifier.value =
        data.map((e) => HouseModel.fromJson(e)).toList();
  }
}