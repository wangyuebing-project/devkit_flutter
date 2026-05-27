import 'package:flutter/material.dart';

import '../shared/models/tool_definition.dart';
import 'tool_registry.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 900) {
          return _DesktopShell(
            tools: appTools,
            selectedIndex: _selectedIndex,
            onSelect: _selectTool,
          );
        }

        return _CompactShell(
          tools: appTools,
          selectedIndex: _selectedIndex,
          onSelect: _selectTool,
        );
      },
    );
  }

  void _selectTool(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
}

class _DesktopShell extends StatelessWidget {
  const _DesktopShell({
    required this.tools,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<ToolDefinition> tools;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: 224,
            child: _SideNavigation(
              tools: tools,
              selectedIndex: selectedIndex,
              onSelect: onSelect,
            ),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _ToolWorkspace(tool: tools[selectedIndex])),
        ],
      ),
    );
  }
}

class _CompactShell extends StatelessWidget {
  const _CompactShell({
    required this.tools,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<ToolDefinition> tools;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final selectedTool = tools[selectedIndex];
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('DevKit Flutter')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              '本地优先开发者工具箱',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '选择一个工具入口，后续阶段会逐个接入可用功能。',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            _ToolGrid(
              tools: tools,
              selectedIndex: selectedIndex,
              onSelect: onSelect,
            ),
            const SizedBox(height: 20),
            _ToolWorkspace(tool: selectedTool, compact: true),
          ],
        ),
      ),
    );
  }
}

class _ToolGrid extends StatelessWidget {
  const _ToolGrid({
    required this.tools,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<ToolDefinition> tools;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth >= 640 ? 3 : 2;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: tools.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: constraints.maxWidth >= 640 ? 2.25 : 1.45,
          ),
          itemBuilder: (context, index) {
            final tool = tools[index];
            return _ToolGridItem(
              tool: tool,
              selected: index == selectedIndex,
              onTap: () => onSelect(index),
            );
          },
        );
      },
    );
  }
}

class _ToolGridItem extends StatelessWidget {
  const _ToolGridItem({
    required this.tool,
    required this.selected,
    required this.onTap,
  });

  final ToolDefinition tool;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: selected
          ? colorScheme.primaryContainer
          : colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: selected ? colorScheme.primary : colorScheme.outlineVariant,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                tool.icon,
                size: 24,
                color: selected
                    ? colorScheme.onPrimaryContainer
                    : colorScheme.primary,
              ),
              const SizedBox(height: 8),
              Text(
                tool.shortTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: selected
                      ? colorScheme.onPrimaryContainer
                      : colorScheme.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SideNavigation extends StatelessWidget {
  const _SideNavigation({
    required this.tools,
    required this.selectedIndex,
    required this.onSelect,
  });

  final List<ToolDefinition> tools;
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: theme.colorScheme.surfaceContainerLowest,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'DevKit Flutter',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '本地优先开发者工具箱',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onSelect,
                  extended: true,
                  minExtendedWidth: 188,
                  destinations: [
                    for (final tool in tools)
                      NavigationRailDestination(
                        icon: Icon(tool.icon),
                        label: Text(tool.title),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ToolWorkspace extends StatelessWidget {
  const _ToolWorkspace({required this.tool, this.compact = false});

  final ToolDefinition tool;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tool.title,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  tool.description,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                if (compact)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: tool.builder(context),
                    ),
                  )
                else
                  Expanded(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: tool.builder(context),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
