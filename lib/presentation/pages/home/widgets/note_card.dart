import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_starting_template/data/models/home_note_item.dart';

const List<Color> _kCardColors = [
  Color(0xFFEDE4D3), // warm sand
  Color(0xFFD9E6F5), // steel mist
  Color(0xFFD8ECD9), // sage
  Color(0xFFF5DDE6), // dusty rose
  Color(0xFFE2DCF5), // soft violet
  Color(0xFFF5E8D5), // warm peach
];

class NoteCard extends StatelessWidget {
  final HomeNoteItem item;
  final int index;
  final VoidCallback? onTap;

  const NoteCard(
      {super.key, required this.item, required this.index, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = _kCardColors[index % _kCardColors.length];
    final isChecklist = item is HomeChecklistNote;

    return Material(
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Colors.black.withValues(alpha: 0.06),
          width: 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(11),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Type icon + title row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      isChecklist
                          ? Icons.checklist_rounded
                          : Icons.sticky_note_2_outlined,
                      size: 16,
                      color: theme.colorScheme.primary.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      item.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Preview text
              Expanded(
                child: Text(
                  item.preview,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 10),
              // Divider + date
              Divider(
                height: 1,
                thickness: 1,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
              ),
              const SizedBox(height: 8),
              Text(
                _formatDate(item.modifiedAt),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    return DateFormat('MMM d').format(dt);
  }
}
