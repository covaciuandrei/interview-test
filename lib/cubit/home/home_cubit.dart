import 'package:injectable/injectable.dart';
import 'package:flutter_starting_template/cubit/base_cubit.dart';
import 'package:flutter_starting_template/cubit/base_state.dart';
import 'package:flutter_starting_template/cubit/home/home_states.dart';
import 'package:flutter_starting_template/data/models/checkbox_list_note.dart';
import 'package:flutter_starting_template/data/models/home_note_item.dart';
import 'package:flutter_starting_template/data/models/note.dart';

@singleton
class HomeCubit extends BaseCubit {
  HomeCubit() : super(InitialState());

  final List<HomeNoteItem> _items = [];

  void load() {
    if (state is HomeLoadedState) return; // already loaded, don't reset
    safeEmit(PendingState());

    final now = DateTime.now();
    _items.addAll([
      HomeNote(
        Note(
          id: '1',
          title: 'Meeting Notes',
          description:
              'Discussed Q3 roadmap. Action items: review PR, update docs, schedule follow-up with all stakeholders.',
          createdAt: now.subtract(const Duration(days: 7)),
          modifiedAt: now.subtract(const Duration(hours: 2)),
        ),
      ),
      HomeChecklistNote(
        id: '2',
        title: 'Shopping List',
        items: [
          CheckboxListNote(
            id: '2a',
            text: 'Milk',
            isChecked: true,
            createdAt: now.subtract(const Duration(days: 1)),
            modifiedAt: now.subtract(const Duration(minutes: 30)),
          ),
          CheckboxListNote(
            id: '2b',
            text: 'Eggs',
            isChecked: false,
            createdAt: now.subtract(const Duration(days: 1)),
            modifiedAt: now.subtract(const Duration(minutes: 30)),
          ),
          CheckboxListNote(
            id: '2c',
            text: 'Bread',
            isChecked: false,
            createdAt: now.subtract(const Duration(days: 1)),
            modifiedAt: now.subtract(const Duration(minutes: 30)),
          ),
          CheckboxListNote(
            id: '2d',
            text: 'Coffee',
            isChecked: true,
            createdAt: now.subtract(const Duration(days: 1)),
            modifiedAt: now.subtract(const Duration(minutes: 30)),
          ),
        ],
        modifiedAt: now.subtract(const Duration(minutes: 30)),
      ),
      HomeNote(
        Note(
          id: '3',
          title: 'Project Ideas',
          description:
              'Flutter: Custom shader effects, adaptive layouts, deep link handling im Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offline Custom shader effects, adaptive layouts, deep link handling improvements, and offlineprovements, and offline-first architecture.',
          createdAt: now.subtract(const Duration(days: 5)),
          modifiedAt: now.subtract(const Duration(days: 1)),
        ),
      ),
      HomeChecklistNote(
        id: '4',
        title: 'Weekend Tasks',
        items: [
          CheckboxListNote(
            id: '4a',
            text: 'Fix kitchen sink',
            isChecked: false,
            createdAt: now.subtract(const Duration(days: 2)),
            modifiedAt: now.subtract(const Duration(days: 2)),
          ),
          CheckboxListNote(
            id: '4b',
            text: 'Call mom',
            isChecked: true,
            createdAt: now.subtract(const Duration(days: 2)),
            modifiedAt: now.subtract(const Duration(days: 2)),
          ),
          CheckboxListNote(
            id: '4c',
            text: 'Gym session',
            isChecked: false,
            createdAt: now.subtract(const Duration(days: 2)),
            modifiedAt: now.subtract(const Duration(days: 2)),
          ),
          CheckboxListNote(
            id: '4d',
            text: 'Read chapter 5',
            isChecked: false,
            createdAt: now.subtract(const Duration(days: 2)),
            modifiedAt: now.subtract(const Duration(days: 2)),
          ),
        ],
        modifiedAt: now.subtract(const Duration(days: 2)),
      ),
      HomeNote(
        Note(
          id: '5',
          title: 'Book Summary',
          description:
              'Atomic Habits: Small changes, remarkable results. Identity-based habits are more powerful than outcome-based habits.',
          createdAt: now.subtract(const Duration(days: 10)),
          modifiedAt: now.subtract(const Duration(days: 3)),
        ),
      ),
      HomeNote(
        Note(
          id: '6',
          title: 'Flutter Tips',
          description:
              'Use const constructors, repaint boundaries, and sliver widgets for performance. Keep widget tree shallow.',
          createdAt: now.subtract(const Duration(days: 15)),
          modifiedAt: now.subtract(const Duration(days: 5)),
        ),
      ),
    ]);

    safeEmit(HomeLoadedState(items: List.unmodifiable(_items)));
  }

  void addItem(HomeNoteItem item) {
    _items.insert(0, item);
    safeEmit(HomeLoadedState(items: List.unmodifiable(_items)));
  }

  void updateItem(HomeNoteItem updated) {
    final idx = _items.indexWhere((e) => e.id == updated.id);
    if (idx != -1) {
      _items[idx] = updated;
      safeEmit(HomeLoadedState(items: List.unmodifiable(_items)));
    }
  }
}
