import 'package:flutter_starting_template/cubit/base_state.dart';
import 'package:flutter_starting_template/data/models/home_note_item.dart';

class HomeLoadedState extends BaseState {
  final List<HomeNoteItem> items;

  HomeLoadedState({required this.items});

  @override
  List<Object?> get props => [items];
}
