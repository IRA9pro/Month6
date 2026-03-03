import 'package:flutter/material.dart';

List<PokeModel> getListPokemon(){
  String bulbaUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/001.png';
  String charmanderUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/004.png';
  String squirtleUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/007.png';
  String butterfreeUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/012.png';
  String pikachuUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/025.png';
  String gastlyUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/092.png';
  String dittoUrl = 'https://upload.wikimedia.org/wikipedia/en/d/d4/Pokemon-Ditto-Artwork.png';
  String mewUrl = 'https://upload.wikimedia.org/wikipedia/en/4/4b/Pok%C3%A9mon_Mew_art.png';
  String aronUrl = 'https://www.pokemon.com/static-assets/content-assets/cms2/img/pokedex/full/304.png';

  List<PokeModel> pokeList = [
    // Bulbasaur
    PokeModel(
      PokeDetails(
        [Ability(name: 'Grass', color: Colors.green), Ability(name: 'Poison', color: Colors.purple)],
        weight: 6.9,
        height: 0.7,
        moves: 'Chlorophyll\nOvergrow',
        description: 'There is a plant seed on its back right from the day this Pokémon is born. The seed slowly grows larger.',
        baseStats: BaseStats(
          hp: 45,
          atk: 49,
          def: 49,
          satk: 65,
          sdef: 65,
          spd: 45,
        ),
      ),
      name: 'Bulbasaur',
      iconUrl: bulbaUrl,
      number: '001',
      color: Colors.green,
    ),

    // Charmander
    PokeModel(
      PokeDetails(
        [Ability(name: 'Fire', color: Colors.orange)],
        weight: 8.5,
        height: 0.6,
        moves: 'Mega-Punch\nFire-Punch',
        description: 'It has a preference for hot things. When it rains, steam is said to spout from the tip of its tail.',
        baseStats: BaseStats(
          hp: 39,
          atk: 52,
          def: 43,
          satk: 60,
          sdef: 50,
          spd: 65,
        ),
      ),
      name: 'Charmander',
      iconUrl: charmanderUrl,
      number: '004',
      color: Colors.orange,
    ),

    // Squirtle
    PokeModel(
      PokeDetails(
        [Ability(name: 'Water', color: Colors.blue)],
        weight: 9.0,
        height: 0.5,
        moves: 'Torrent\nRain-Dish',
        description: 'When it retracts its long neck into its shell, it squirts out water with vigorous force.',
        baseStats: BaseStats(
          hp: 44,
          atk: 48,
          def: 65,
          satk: 50,
          sdef: 64,
          spd: 43,
        ),
      ),
      name: 'Squirtle',
      iconUrl: squirtleUrl,
      number: '007',
      color: Colors.blue,
    ),

    // Butterfree
    PokeModel(
      PokeDetails(
        [Ability(name: 'Bug', color: Colors.green), Ability(name: 'Flying', color: Colors.blue)],
        weight: 32.0,
        height: 1.1,
        moves: 'Compound-Eyes\nTinted-Lens',
        description: 'In battle, it flaps its wings at great speed to release highly toxic dust into the air.',
        baseStats: BaseStats(
          hp: 60,
          atk: 45,
          def: 50,
          satk: 90,
          sdef: 80,
          spd: 70,
        ),
      ),
      name: 'Butterfree',
      iconUrl: butterfreeUrl,
      number: '012',
      color: Colors.purple,
    ),

    // Pikachu
    PokeModel(
      PokeDetails(
        [Ability(name: 'Electric', color: Colors.yellow)],
        weight: 6.0,
        height: 0.4,
        moves: 'Mega-Punch\nPay-Day',
        description: 'Pikachu that can generate powerful electricity have cheek sacs that are extra soft and super stretchy.',
        baseStats: BaseStats(
          hp: 35,
          atk: 55,
          def: 40,
          satk: 50,
          sdef: 50,
          spd: 90,
        ),
      ),
      name: 'Pikachu',
      iconUrl: pikachuUrl,
      number: '025',
      color: Colors.yellow,
    ),

    // Gastly
    PokeModel(
      PokeDetails(
        [Ability(name: 'Ghost', color: Colors.purple), Ability(name: 'Poison', color: Colors.purple)],
        weight: 0.1,
        height: 1.3,
        moves: 'Levitate',
        description: 'Born from gases, anyone would faint if engulfed by its gaseous body, which contains poison.',
        baseStats: BaseStats(
          hp: 30,
          atk: 35,
          def: 30,
          satk: 100,
          sdef: 35,
          spd: 80,
        ),
      ),
      name: 'Gastly',
      iconUrl: gastlyUrl,
      number: '092',
      color: Colors.purple,
    ),

    // Ditto
    PokeModel(
      PokeDetails(
        [Ability(name: 'Normal', color: Colors.brown)],
        weight: 4.0,
        height: 0.3,
        moves: 'Limber\nImposter',
        description: 'It can reconstitute its entire cellular structure to change into what it sees, but it returns to normal when it relaxes.',
        baseStats: BaseStats(
          hp: 48,
          atk: 48,
          def: 48,
          satk: 48,
          sdef: 48,
          spd: 48,
        ),
      ),
      name: 'Ditto',
      iconUrl: dittoUrl,
      number: '132',
      color: Colors.purple,
    ),

    // Mew
    PokeModel(
      PokeDetails(
        [Ability(name: 'Psychic', color: Colors.pink)],
        weight: 4.0,
        height: 0.4,
        moves: 'Synchronize',
        description: 'When viewed through a microscope, this Pokémon\'s short, fine, delicate hair can be seen.',
        baseStats: BaseStats(
          hp: 100,
          atk: 100,
          def: 100,
          satk: 100,
          sdef: 100,
          spd: 100,
        ),
      ),
      name: 'Mew',
      iconUrl: mewUrl,
      number: '152',
      color: Colors.pink,
    ),

    // Aron
    PokeModel(
      PokeDetails(
        [Ability(name: 'Steel', color: Colors.grey), Ability(name: 'Rock', color: Colors.brown)],
        weight: 60.0,
        height: 0.4,
        moves: 'Sturdy\nRock-Head',
        description: 'It eats iron ore - and sometimes railroad tracks - to build up the steel armor that protects its body.',
        baseStats: BaseStats(
          hp: 50,
          atk: 70,
          def: 100,
          satk: 40,
          sdef: 40,
          spd: 30,
        ),
      ),
      name: 'Aron',
      iconUrl: aronUrl,
      number: '304',
      color: Colors.grey,
    ),
  ];
  return pokeList;
}

class PokeModel {
  final String name;
  final String iconUrl;
  final String number;
  final Color color;
  final PokeDetails pokeDetails;

  PokeModel(this.pokeDetails, {
    required this.name,
    required this.iconUrl,
    required this.number,
    required this.color,
  });
}

class PokeDetails {
  final List<Ability> abilities;
  final double weight;
  final double height;
  final String moves;
  final String description;
  final BaseStats baseStats;

  PokeDetails(this.abilities, {required this.weight, required this.height, required this.moves, required this.description, required this.baseStats});
}

class BaseStats {
  final int hp;
  final int atk;
  final int def;
  final int satk;
  final int sdef;
  final int spd;

  BaseStats({required this.hp, required this.atk, required this.def, required this.satk, required this.sdef, required this.spd});
}

class Ability {
  final String name;
  final Color color;

  Ability({required this.name, required this.color});
}
