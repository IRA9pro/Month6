import 'package:flutter/material.dart';
import 'package:month6/poke_model.dart';

final double mainFontSize = 12;

class PokeSpecsWidget extends StatefulWidget {
  final PokeModel model;

  const PokeSpecsWidget({super.key, required this.model});

  @override
  State<PokeSpecsWidget> createState() => _PokeSpecsWidgetState();
}

class _PokeSpecsWidgetState extends State<PokeSpecsWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          abilities(),

          // About
          Text(
            'About',
            style: TextStyle(color: widget.model.color),
          ),
          Row(children: [
            detailsBox('Weight', '${widget.model.pokeDetails.weight} kg', Icon(Icons.line_weight_outlined)),
            detailsBox('Height', '${widget.model.pokeDetails.height} m', Icon(Icons.height_outlined)),
            detailsBox('Moves', widget.model.pokeDetails.moves, Icon(Icons.height_outlined)),
          ],),
          SizedBox(height: 16),
          Text(widget.model.pokeDetails.description,
              textAlign: TextAlign.start),
          SizedBox(height: 16),

          // Stats
          Text(
            'Base Stats',
            style: TextStyle(color: widget.model.color),
          ),
          baseStats()
        ],
      ),
    );
  }

  Center abilities() {
    return Center(
      child: SizedBox(
        height: 60,
        child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.model.pokeDetails.abilities.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Container(
                        decoration: BoxDecoration(
                            color:
                                widget.model.pokeDetails.abilities[index].color,
                            borderRadius: BorderRadius.circular(100)),
                        child: Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Text(
                            widget.model.pokeDetails.abilities[index].name,
                            style: TextStyle(color: Colors.white),
                          ),
                        )),
                  ],
                ),
              );
            }),
      ),
    );
  }

  SizedBox detailsBox(String badge, String info, Icon icon) {
    return SizedBox(
          width: 110,
          child: Center(
            child: Column(
              children: [
                Spacer(),
                Row(children: [
                  icon,
                  Text(info, style: TextStyle(
                      fontSize: mainFontSize,
                      fontWeight: FontWeight.w100))
                ]),
                SizedBox(height: 20),
                Text(badge, style: TextStyle(
                    color: Colors.grey,
                    fontSize: 10,
                    fontWeight: FontWeight.w100))
              ],
            ),
          ),
        );
  }

  SizedBox baseStats() {
    return SizedBox(
      height: 60,
      child: ListView.builder(
          itemCount: 6,
          itemBuilder: (context, index) {
            return Column(
              children: [],
            );
          }),
    );
  }

// SizedBox sats() {
//   return
// }
}
