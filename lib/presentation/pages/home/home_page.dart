import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_starting_template/core/app_router.gr.dart';
import 'package:flutter_starting_template/core/injection.dart';
import 'package:flutter_starting_template/cubit/base_state.dart';
import 'package:flutter_starting_template/cubit/home/home_cubit.dart';
import 'package:flutter_starting_template/cubit/home/home_states.dart';
import 'package:flutter_starting_template/data/models/home_note_item.dart';
import 'package:flutter_starting_template/presentation/pages/home/widgets/note_card.dart';

@RoutePage()
class HomePage extends StatefulWidget implements AutoRouteWrapper {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (_) => getIt<HomeCubit>(),
      child: this,
    );
  }
}

enum _SortOption { modifiedDesc, modifiedAsc, titleAz, titleZa }
enum _FilterType { all, notes, checklists }

class _HomePageState extends State<HomePage> {
  final _searchController = TextEditingController();
  String _query = '';
  _SortOption _sort = _SortOption.modifiedDesc;
  _FilterType _filter = _FilterType.all;

  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().load();
    _searchController.addListener(() {
      setState(() => _query = _searchController.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<HomeNoteItem> _applyFilters(List<HomeNoteItem> items) {
    var result = items.where((item) {
      // text search
      if (_query.isNotEmpty) {
        final q = _query;
        if (!item.title.toLowerCase().contains(q) &&
            !item.preview.toLowerCase().contains(q)) return false;
      }
      // type filter
      if (_filter == _FilterType.notes && item is! HomeNote) return false;
      if (_filter == _FilterType.checklists &&
          item is! HomeChecklistNote) return false;
      return true;
    }).toList();

    result.sort((a, b) {
      switch (_sort) {
        case _SortOption.modifiedDesc:
          return b.modifiedAt.compareTo(a.modifiedAt);
        case _SortOption.modifiedAsc:
          return a.modifiedAt.compareTo(b.modifiedAt);
        case _SortOption.titleAz:
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        case _SortOption.titleZa:
          return b.title.toLowerCase().compareTo(a.title.toLowerCase());
      }
    });
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<HomeCubit, BaseState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: theme.colorScheme.surface,
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                floating: true,
                snap: true,
                expandedHeight: 110,
                backgroundColor: theme.colorScheme.surface,
                surfaceTintColor: Colors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding:
                      const EdgeInsets.only(left: 20, bottom: 14, right: 16),
                  title: Text(
                    'My Notes',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: TextField(
                    controller: _searchController,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: 'Search notes...',
                      prefixIcon: const Icon(Icons.search_rounded, size: 20),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close_rounded, size: 18),
                              onPressed: () => _searchController.clear(),
                            )
                          : null,
                      filled: true,
                      fillColor: theme.colorScheme.surfaceContainerHighest,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ),
              if (state is HomeLoadedState) ...[
                SliverToBoxAdapter(
                  child: _FilterSortBar(
                    filter: _filter,
                    sort: _sort,
                    onFilterChanged: (f) => setState(() => _filter = f),
                    onSortChanged: (s) => setState(() => _sort = s),
                  ),
                ),
                () {
                  final filtered = _applyFilters(state.items);
                  if (filtered.isEmpty) {
                    return SliverFillRemaining(
                      child: _query.isNotEmpty
                          ? _NoResults(query: _query)
                          : const _EmptyState(),
                    );
                  }
                  return SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.0,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => NoteCard(
                          item: filtered[index],
                          index: index,
                          onTap: () => AutoRouter.of(context).push(
                            EditNoteRoute(item: filtered[index]),
                          ),
                        ),
                        childCount: filtered.length,
                      ),
                    ),
                  );
                }(),
              ] else if (state is PendingState)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () =>
                AutoRouter.of(context).push( EditNoteRoute()),
            icon: const Icon(Icons.add_rounded),
            label: const Text('New Note'),
            elevation: 3,
          ),
        );
      },
    );
  }
}

class _NoResults extends StatelessWidget {
  final String query;
  const _NoResults({required this.query});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 56,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
            ),
            const SizedBox(height: 16),
            Text(
              'No results for $query',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleSmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.edit_note_rounded,
                size: 48,
                color: theme.colorScheme.primary.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No notes yet',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'There are no notes at the moment. You can tap the button below to add one.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add_rounded),
              label: const Text('Create your first note'),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Filter / Sort bar ─────────────────────────────────────────────────────────

class _FilterSortBar extends StatelessWidget {
  final _FilterType filter;
  final _SortOption sort;
  final ValueChanged<_FilterType> onFilterChanged;
  final ValueChanged<_SortOption> onSortChanged;

  const _FilterSortBar({
    required this.filter,
    required this.sort,
    required this.onFilterChanged,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 12),
      child: Row(
        children: [
          _FilterChip(
            label: 'All',
            selected: filter == _FilterType.all,
            onTap: () => onFilterChanged(_FilterType.all),
          ),
          const SizedBox(width: 6),
          _FilterChip(
            label: 'Notes',
            icon: Icons.sticky_note_2_outlined,
            selected: filter == _FilterType.notes,
            onTap: () => onFilterChanged(_FilterType.notes),
          ),
          const SizedBox(width: 6),
          _FilterChip(
            label: 'Lists',
            icon: Icons.checklist_rounded,
            selected: filter == _FilterType.checklists,
            onTap: () => onFilterChanged(_FilterType.checklists),
          ),
          const Spacer(),
          PopupMenuButton<_SortOption>(
            initialValue: sort,
            onSelected: onSortChanged,
            tooltip: 'Sort',
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sort_rounded,
                    size: 18,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
                const SizedBox(width: 4),
                Text(
                  _sortLabel(sort),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: _SortOption.modifiedDesc,
                child: Text('Newest first'),
              ),
              PopupMenuItem(
                value: _SortOption.modifiedAsc,
                child: Text('Oldest first'),
              ),
              PopupMenuItem(
                value: _SortOption.titleAz,
                child: Text('Title A \u2192 Z'),
              ),
              PopupMenuItem(
                value: _SortOption.titleZa,
                child: Text('Title Z \u2192 A'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _sortLabel(_SortOption s) {
    switch (s) {
      case _SortOption.modifiedDesc:
        return 'Newest';
      case _SortOption.modifiedAsc:
        return 'Oldest';
      case _SortOption.titleAz:
        return 'A \u2192 Z';
      case _SortOption.titleZa:
        return 'Z \u2192 A';
    }
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primary
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 14,
                color: selected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: selected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface.withValues(alpha: 0.7),
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}