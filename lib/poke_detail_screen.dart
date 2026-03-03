import 'package:flutter/material.dart';
import 'package:month6/poke_model.dart';
import 'package:month6/poke_specs_widget.dart';

class PokeDetailScreen extends StatefulWidget {
  final PokeModel model;

  const PokeDetailScreen({super.key, required this.model});

  @override
  State<PokeDetailScreen> createState() => _PokeDetailScreenState();
}

class _PokeDetailScreenState extends State<PokeDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.model.color,
      body: SafeArea(
        child: Screen(context),
      ),
    );
  }

  Padding Screen(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Stack(
        children: [
          Row(
            children: [
              GestureDetector(
                  child: Icon(Icons.arrow_back, color: Colors.white),
                  onTap: () {
                    Navigator.pop(context);
                  }),
              SizedBox(width: 16),
              Text(
                widget.model.name,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w800),
              ),
              Spacer(),
              Text(
                '#${widget.model.number}',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800),
              ),
            ],
          ),
          Align(
              alignment: Alignment.topRight,
              child: Icon(Icons.catching_pokemon,
                  size: 300, color: Colors.white.withValues(alpha: 0.2))),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(16)),
              height: MediaQuery.of(context).size.height * 0.6,
            ),
          ),
          Align(
              alignment: Alignment(0, -0.7),
              child: Image.network(widget.model.iconUrl, height: 300)),
          Positioned(
              top: 350,
              left: 0,
              right: 0,
              child: PokeSpecsWidget(model: widget.model))
        ],
      ),
    );
  }
}
