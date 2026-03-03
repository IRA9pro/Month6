import 'package:flutter/material.dart';
import 'package:month6/poke_model.dart';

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
          Abilites(),
          Text(
            'About',
            style: TextStyle(color: widget.model.color),
          ),
          AboutRow(),
          SizedBox(height: 16),
          Text(widget.model.pokeDetails.description,
              textAlign: TextAlign.start),
          SizedBox(height: 16),
          Text(
            'Base Stats',
            style: TextStyle(color: widget.model.color),
          ),
          BaseStats()
        ],
      ),
    );
  }

  SizedBox Abilites() {
    return SizedBox(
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
    );
  }

  SizedBox AboutRow() {
    double boxWeight = 100;
    return SizedBox(
      height: 80,
      child: Row(
        children: [
          SizedBox(
            width: boxWeight,
            child: Center(
              child: Column(
                children: [
                  Spacer(),
                  Row(children: [
                    Icon(Icons.monitor_weight),
                    Text('${widget.model.pokeDetails.weight} kg')
                  ]),
                  SizedBox(height: 20),
                  Text('Weight')
                ],
              ),
            ),
          ),
          SizedBox(
            width: boxWeight,
            child: Center(
              child: Column(
                children: [
                  Spacer(),
                  Row(children: [
                    Icon(Icons.height_outlined),
                    Text('${widget.model.pokeDetails.height} m')
                  ]),
                  SizedBox(height: 20),
                  Text('Height')
                ],
              ),
            ),
          ),
          SizedBox(
            width: boxWeight,
            child: Center(
              child: Column(
                children: [
                  Spacer(),
                  Row(children: [
                    Text(widget.model.pokeDetails.moves)
                  ]),
                  SizedBox(height: 20),
                  Text('Moves')
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  SizedBox BaseStats() {
    return SizedBox(
      height: 60,
      child: ListView.builder(
          itemCount: 6,
          itemBuilder: (context, index) {
            return null;
          }),
    );
  }
}
