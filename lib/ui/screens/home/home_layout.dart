import 'dart:convert';

import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../../models/home_feed.dart';

/// Keep unknown sections visible, and distinguish repeated shelves.
Map<String, HomeSection?> homeEntries(HomeFeed feed) {
  final entries = <String, HomeSection?>{
    if (feed.shortcuts.isNotEmpty) 'shortcuts': null,
  };
  for (final section in feed.sections) {
    final base = section.uri.isEmpty
        ? '${section.kind.name}:${section.title}'
        : section.uri;
    var id = base;
    var n = 1;
    while (entries.containsKey(id)) {
      id = '$base#${n++}';
    }
    entries[id] = section;
  }
  return entries;
}

class HomeLayout {
  final List<String> order;
  final Set<String> hidden;
  HomeLayout(this.order, this.hidden);

  factory HomeLayout.read(String data, Iterable<String> ids) {
    try {
      final map = jsonDecode(data) as Map;
      final order = (map['order'] as List? ?? []).whereType<String>().where(
        ids.contains,
      );
      final hidden = (map['hidden'] as List? ?? []).whereType<String>().toSet();
      return HomeLayout({...order, ...ids}.toList(), hidden);
    } catch (_) {
      return HomeLayout(ids.toList(), {});
    }
  }
  String encode() => jsonEncode({'order': order, 'hidden': hidden.toList()});
}

class HomeEditor extends StatefulWidget {
  const HomeEditor({super.key, required this.entries, required this.layout});
  final Map<String, HomeSection?> entries;
  final HomeLayout layout;
  @override
  State<HomeEditor> createState() => _HomeEditorState();
}

class _HomeEditorState extends State<HomeEditor> {
  late final layout = widget.layout;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final order = layout.order;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.editHome),
        actions: [
          IconButton(
            tooltip: l.settingsAnimDebugResetAll,
            icon: const Icon(Icons.restore_rounded),
            onPressed: () => Navigator.pop(context, '{}'),
          ),
          IconButton(
            tooltip: l.commonDone,
            icon: const Icon(Icons.check_rounded),
            onPressed: () => Navigator.pop(context, layout.encode()),
          ),
        ],
      ),
      body: SafeArea(
        child: ReorderableListView.builder(
          buildDefaultDragHandles: false,
          onReorderItem: (from, to) =>
              setState(() => order.insert(to, order.removeAt(from))),
          itemCount: order.length,
          itemBuilder: (context, i) {
            final key = order[i];
            final section = widget.entries[key];
            final title = section == null
                ? l.homeShortcutsLabel
                : section.title.trim().isEmpty
                ? l.homeFeedLabel
                : section.title;
            final visible = !layout.hidden.contains(key);
            return ListTile(
              key: ValueKey(key),
              leading: ReorderableDragStartListener(
                index: i,
                child: const Padding(
                  padding: EdgeInsets.all(10),
                  child: Icon(Icons.drag_handle),
                ),
              ),
              title: Text(title),
              trailing: Switch(
                value: visible,
                onChanged: (show) => setState(() {
                  if (show) {
                    layout.hidden.remove(key);
                  } else {
                    layout.hidden.add(key);
                  }
                }),
              ),
            );
          },
        ),
      ),
    );
  }
}
