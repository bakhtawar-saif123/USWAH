import 'package:flutter/material.dart';
import 'uswah_theme.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.active});
  final String active;

  static const items = [
    ('Journey', Icons.route_outlined, '/journey'),
    ('Seerah', Icons.menu_book_outlined, '/seerah'),
    ('Scenarios', Icons.forum_outlined, '/scenarios'),
    ('Journal', Icons.edit_note_outlined, '/journal'),
    ('Analytics', Icons.query_stats_outlined, '/analytics'),
  ];

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(top: BorderSide(color: UswahColors.border)),
    ),
    padding: const EdgeInsets.only(top: 7, bottom: 5),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: items.map((item) {
        final selected = item.$1 == active;
        return InkWell(
          onTap: () => Navigator.pushReplacementNamed(context, item.$3),
          child: SizedBox(
            width: 68,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(item.$2, size: 21, color: selected ? UswahColors.green : UswahColors.muted),
              const SizedBox(height: 3),
              Text(item.$1, maxLines: 1, style: UswahText.body(
                size: 9, color: selected ? UswahColors.green : UswahColors.muted,
                weight: selected ? FontWeight.w700 : FontWeight.normal,
              )),
            ]),
          ),
        );
      }).toList(),
    ),
  );
}
