import 'package:flutter/material.dart';

import 'poke_model.dart';

class PokemonCardWidget extends StatefulWidget {
  final PokeModel pokeModel;

  const PokemonCardWidget({super.key, required this.pokeModel});

  @override
  State<PokemonCardWidget> createState() => _PokemonCardWidgetState();
}

class _PokemonCardWidgetState extends State<PokemonCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: widget.pokeModel.color, width: 4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              '#${widget.pokeModel.number}',
              style: TextStyle(color: widget.pokeModel.color),
            ),
          ),
          Center(child: Image.network(widget.pokeModel.iconUrl, height: 50)),
          Spacer(),
          Container(
            decoration: BoxDecoration(color: widget.pokeModel.color),
            width: MediaQuery.of(context).size.width,
            child: Text(
              widget.pokeModel.name,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
