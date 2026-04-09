import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_starting_template/core/injection.dart';
import 'package:flutter_starting_template/cubit/home/home_cubit.dart';
import 'package:flutter_starting_template/data/models/checkbox_list_note.dart';
import 'package:flutter_starting_template/data/models/home_note_item.dart';
import 'package:flutter_starting_template/data/models/note.dart';

@RoutePage()
class EditNotePage extends StatefulWidget {
  /// Pass an existing item to pre-fill the form (edit mode).
  /// Leave null for add mode.
  final HomeNoteItem? item;

  const EditNotePage({super.key, this.item});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  late _NoteType _type;
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  // Checklist items (only used when _type == _NoteType.checklist)
  late List<_CheckItem> _checkItems;

  bool get _isEditing => widget.item != null;

  @override
  void initState() {
    super.initState();

    if (widget.item is HomeChecklistNote) {
      _type = _NoteType.checklist;
      final cl = widget.item as HomeChecklistNote;
      _titleController = TextEditingController(text: cl.title);
      _bodyController = TextEditingController();
      _checkItems = cl.items
          .map((e) => _CheckItem(text: e.text, isChecked: e.isChecked))
          .toList();
    } else if (widget.item is HomeNote) {
      _type = _NoteType.note;
      final n = widget.item as HomeNote;
      _titleController = TextEditingController(text: n.note.title);
      _bodyController = TextEditingController(text: n.note.description);
      _checkItems = [];
    } else {
      // Add mode — default to plain note
      _type = _NoteType.note;
      _titleController = TextEditingController();
      _bodyController = TextEditingController();
      _checkItems = [_CheckItem()];
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _switchType(_NoteType type) {
    if (_type == type) return;
    setState(() {
      _type = type;
      if (type == _NoteType.checklist && _checkItems.isEmpty) {
        _checkItems = [_CheckItem()];
      }
    });
  }

  void _addCheckItem() {
    setState(() => _checkItems.add(_CheckItem()));
  }

  void _removeCheckItem(int index) {
    setState(() => _checkItems.removeAt(index));
  }

  void _onSave() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    final cubit = getIt<HomeCubit>();
    final now = DateTime.now();

    if (_type == _NoteType.note) {
      final existingNote = _isEditing ? (widget.item as HomeNote).note : null;
      final updated = HomeNote(
        Note(
          id: existingNote?.id ?? now.millisecondsSinceEpoch.toString(),
          title: title,
          description: _bodyController.text.trim(),
          createdAt: existingNote?.createdAt ?? now,
          modifiedAt: now,
        ),
      );
      _isEditing ? cubit.updateItem(updated) : cubit.addItem(updated);
    } else {
      final checkItems = _checkItems
          .asMap()
          .entries
          .map((e) => e.value.toModel(_isEditing
              ? (widget.item as HomeChecklistNote).items.length > e.key
                  ? (widget.item as HomeChecklistNote).items[e.key].id
                  : '${widget.item!.id}_${e.key}'
              : '${now.millisecondsSinceEpoch}_${e.key}'))
          .toList();

      final existingId =
          _isEditing ? widget.item!.id : now.millisecondsSinceEpoch.toString();

      final updated = HomeChecklistNote(
        id: existingId,
        title: title,
        items: checkItems,
        modifiedAt: now,
      );
      _isEditing ? cubit.updateItem(updated) : cubit.addItem(updated);
    }

    AutoRouter.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => AutoRouter.of(context).maybePop(),
        ),
        title: Text(
          _isEditing ? 'Edit note' : 'New note',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed: _onSave,
              style: FilledButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                minimumSize: const Size(0, 36),
              ),
              child: const Text('Save'),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Type toggle — only shown when creating a new note
          if (!_isEditing) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: SegmentedButton<_NoteType>(
                segments: const [
                  ButtonSegment(
                    value: _NoteType.note,
                    icon: Icon(Icons.sticky_note_2_outlined, size: 16),
                    label: Text('Note'),
                  ),
                  ButtonSegment(
                    value: _NoteType.checklist,
                    icon: Icon(Icons.checklist_rounded, size: 16),
                    label: Text('Checklist'),
                  ),
                ],
                selected: {_type},
                onSelectionChanged: (s) => _switchType(s.first),
                style: const ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ] else
            const SizedBox(height: 12),
          // Title field
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _titleController,
              textCapitalization: TextCapitalization.sentences,
              style: theme.textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.5),
              decoration: InputDecoration(
                hintText: 'Title',
                hintStyle: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.25),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              maxLines: 2,
              minLines: 1,
            ),
          ),
          const Divider(indent: 16, endIndent: 16, height: 20),
          // Body — switches between text area and checklist
          Expanded(
            child: _type == _NoteType.note
                ? _NoteBody(controller: _bodyController)
                : _ChecklistBody(
                    items: _checkItems,
                    onAdd: _addCheckItem,
                    onRemove: _removeCheckItem,
                    onToggle: (i, v) =>
                        setState(() => _checkItems[i].isChecked = v),
                    onTextChanged: (i, v) => _checkItems[i].text = v,
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Note body ────────────────────────────────────────────────────────────────

class _NoteBody extends StatelessWidget {
  final TextEditingController controller;
  const _NoteBody({required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: controller,
        textCapitalization: TextCapitalization.sentences,
        style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
        decoration: InputDecoration(
          hintText: 'Start writing…',
          hintStyle: theme.textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            height: 1.6,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        maxLines: null,
        expands: true,
      ),
    );
  }
}

// ── Checklist body ───────────────────────────────────────────────────────────

class _ChecklistBody extends StatelessWidget {
  final List<_CheckItem> items;
  final VoidCallback onAdd;
  final void Function(int) onRemove;
  final void Function(int, bool) onToggle;
  final void Function(int, String) onTextChanged;

  const _ChecklistBody({
    required this.items,
    required this.onAdd,
    required this.onRemove,
    required this.onToggle,
    required this.onTextChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 80),
      children: [
        ...List.generate(items.length, (i) {
          final item = items[i];
          return _ChecklistRow(
            key: ObjectKey(item),
            item: item,
            onToggle: (v) => onToggle(i, v),
            onTextChanged: (v) => onTextChanged(i, v),
            onRemove: items.length > 1 ? () => onRemove(i) : null,
          );
        }),
        TextButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add_rounded, size: 18),
          label: const Text('Add item'),
          style: TextButton.styleFrom(
            foregroundColor: theme.colorScheme.primary,
            alignment: Alignment.centerLeft,
          ),
        ),
      ],
    );
  }
}

class _ChecklistRow extends StatefulWidget {
  final _CheckItem item;
  final void Function(bool) onToggle;
  final void Function(String) onTextChanged;
  final VoidCallback? onRemove;

  const _ChecklistRow({
    super.key,
    required this.item,
    required this.onToggle,
    required this.onTextChanged,
    this.onRemove,
  });

  @override
  State<_ChecklistRow> createState() => _ChecklistRowState();
}

class _ChecklistRowState extends State<_ChecklistRow> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.item.text);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final checked = widget.item.isChecked;

    return Row(
      children: [
        Checkbox(
          value: checked,
          onChanged: (v) => widget.onToggle(v ?? false),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        Expanded(
          child: TextField(
            controller: _ctrl,
            onChanged: widget.onTextChanged,
            textCapitalization: TextCapitalization.sentences,
            style: theme.textTheme.bodyLarge?.copyWith(
              decoration: checked ? TextDecoration.lineThrough : null,
              color: checked
                  ? theme.colorScheme.onSurface.withValues(alpha: 0.4)
                  : null,
            ),
            decoration: InputDecoration(
              hintText: 'Item',
              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
        if (widget.onRemove != null)
          IconButton(
            icon: Icon(Icons.close_rounded,
                size: 18,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.35)),
            onPressed: widget.onRemove,
            splashRadius: 18,
          ),
      ],
    );
  }
}

// ── Helpers ───────────────────────────────────────────────────────────────────

enum _NoteType { note, checklist }

class _CheckItem {
  String text;
  bool isChecked;

  _CheckItem({this.text = '', this.isChecked = false});

  CheckboxListNote toModel(String id) {
    final now = DateTime.now();
    return CheckboxListNote(
      id: id,
      text: text,
      isChecked: isChecked,
      createdAt: now,
      modifiedAt: now,
    );
  }
}
