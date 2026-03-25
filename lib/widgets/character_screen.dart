import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:month6/widgets/character_widget.dart';
import 'package:month6/cubit/character_cubit.dart';

import '../data/injection.dart';

class CharacterScreen extends StatefulWidget {
  const CharacterScreen({super.key});

  @override
  State<CharacterScreen> createState() => _CharacterScreenState();
}

class _CharacterScreenState extends State<CharacterScreen> {
  final cubit = getIt<CharacterCubit>()..getCharacter();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
        cubit.getNextPage();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CharacterCubit, CharacterState>(
          bloc: cubit,
          builder: (context, state) {
            final list = state.list ?? [];
            return ListView.builder(
              controller: _scroll,
              itemCount: list.length + (state.isLoading == true ? 1 : 0),
              itemBuilder: (_, i) {
                if (i < list.length) return CharacterWidget(character: list[i]);
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }
}
