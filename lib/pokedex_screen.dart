import 'package:flutter/material.dart';
import 'package:month6/poke_detail_screen.dart';
import 'package:month6/poke_model.dart';
import 'package:month6/pokemon_card_widget.dart';

class PokedexScreen extends StatefulWidget {
  const PokedexScreen({super.key});

  @override
  State<PokedexScreen> createState() => _PokedexScreenState();
}

class _PokedexScreenState extends State<PokedexScreen> {
  @override
  Widget build(BuildContext context) {
    final listPoke = getListPokemon();
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(Icons.catching_pokemon),
                  SizedBox(width: 16),
                  Text(
                    'Pokédex',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                  Spacer(),
                  Icon(Icons.arrow_downward, size: 40),
                ],
              ),
              SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  itemBuilder: (context, index) {
                    final item = listPoke[index];
                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (context) =>
                                  PokeDetailScreen(model: item)),
                        );
                      },
                      child: PokemonCardWidget(pokeModel: item),
                    );
                  },
                  itemCount: listPoke.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
