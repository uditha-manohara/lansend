import 'dart:io';

import 'package:bitsdojo_window/bitsdojo_window.dart';
import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter/material.dart';
import 'package:lansend_app/config/brand.dart';
import 'package:lansend_app/config/init.dart';
import 'package:lansend_app/pages/home_page_controller.dart';
import 'package:lansend_app/pages/receive_history_page.dart';
import 'package:lansend_app/pages/tabs/receive_tab.dart';
import 'package:lansend_app/pages/tabs/send_tab.dart';
import 'package:lansend_app/pages/tabs/settings_tab.dart';
import 'package:lansend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:lansend_app/provider/settings_provider.dart';
import 'package:lansend_app/util/native/cross_file_converters.dart';
import 'package:lansend_app/util/native/platform_check.dart';
import 'package:lansend_app/widget/lansend_logo.dart';
import 'package:lansend_app/widget/lansend_ui.dart';
import 'package:lansend_app/widget/responsive_builder.dart';
import 'package:refena_flutter/refena_flutter.dart';

enum HomeTab {
  send(Icons.radar_rounded),
  receive(Icons.move_to_inbox_outlined),
  history(Icons.schedule_rounded),
  settings(Icons.tune_rounded)
  ;

  const HomeTab(this.icon);

  final IconData icon;

  String get label => switch (this) {
    HomeTab.send => 'Nearby',
    HomeTab.receive => 'Inbox',
    HomeTab.history => 'Activity',
    HomeTab.settings => 'Settings',
  };
}

class HomePage extends StatefulWidget {
  final HomeTab initialTab;

  /// It is important for the initializing step because the first init clears
  /// the cache.
  final bool appStart;

  const HomePage({required this.initialTab, required this.appStart, super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with Refena {
  bool _showDropTarget = false;

  @override
  void initState() {
    super.initState();
    ensureRef((ref) async {
      ref.redux(homePageControllerProvider).dispatch(ChangeTabAction(widget.initialTab));
      await postInit(context, ref, widget.appStart);
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(homePageControllerProvider);

    return DropTarget(
      onDragEntered: (_) => setState(() => _showDropTarget = true),
      onDragExited: (_) => setState(() => _showDropTarget = false),
      onDragDone: (event) async {
        setState(() => _showDropTarget = false);
        if (event.files.length == 1 && Directory(event.files.first.path).existsSync()) {
          await ref.redux(selectedSendingFilesProvider).dispatchAsync(AddDirectoryAction(event.files.first.path));
        } else {
          await ref
              .redux(selectedSendingFilesProvider)
              .dispatchAsync(
                AddFilesAction(files: event.files, converter: CrossFileConverters.convertXFile),
              );
        }
        vm.changeTab(HomeTab.send);
      },
      child: ResponsiveBuilder(
        builder: (sizing) {
          final mobile = sizing.isMobile;
          return Scaffold(
            backgroundColor: Colors.transparent,
            body: LANSendBackdrop(
              child: SafeArea(
                top: checkPlatform([TargetPlatform.android, TargetPlatform.iOS]),
                child: Column(
                  children: [
                    _TopBar(currentTab: vm.currentTab, onSelected: vm.changeTab, compact: mobile),
                    Expanded(
                      child: Stack(
                        children: [
                          PageView(
                            controller: vm.controller,
                            physics: const NeverScrollableScrollPhysics(),
                            children: const [
                              SendTab(),
                              ReceiveTab(),
                              ReceiveHistoryPage(embedded: true),
                              SettingsTab(),
                            ],
                          ),
                          if (_showDropTarget) const _DropOverlay(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  final HomeTab currentTab;
  final ValueChanged<HomeTab> onSelected;
  final bool compact;

  const _TopBar({required this.currentTab, required this.onSelected, required this.compact});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch(settingsProvider);
    final topInset = checkPlatform([TargetPlatform.macOS]) ? 18.0 : 4.0;
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: (compact ? 72 : 78) + topInset,
      padding: EdgeInsets.fromLTRB(compact ? 14 : 26, topInset, compact ? 10 : 18, 0),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(bottom: BorderSide(color: scheme.outline.withValues(alpha: 0.7))),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: MoveWindow()),
          Row(
            children: [
              const LANSendLogo(withText: false, size: 36),
              const SizedBox(width: 10),
              if (!compact)
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LANSendBrand.productName,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: -0.5),
                    ),
                    Text(
                      'by Neziora Softwares',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, letterSpacing: 0.2),
                    ),
                  ],
                ),
              SizedBox(width: compact ? 8 : 34),
              Expanded(
                child: Align(
                  alignment: compact ? Alignment.centerLeft : Alignment.center,
                  child: Row(
                    mainAxisAlignment: compact ? MainAxisAlignment.spaceEvenly : MainAxisAlignment.start,
                    children: HomeTab.values
                        .map(
                          (tab) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: _TopBarItem(
                              tab: tab,
                              selected: currentTab == tab,
                              compact: compact,
                              onTap: () => onSelected(tab),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ),
              if (!compact) ...[
                const SizedBox(width: 20),
                Container(width: 1, height: 24, color: scheme.outline),
                const SizedBox(width: 16),
                Icon(Icons.circle, size: 8, color: scheme.primary),
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 150),
                  child: Text(
                    settings.alias,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _TopBarItem extends StatelessWidget {
  final HomeTab tab;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  const _TopBarItem({required this.tab, required this.selected, required this.compact, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: compact ? tab.label : '',
      child: Semantics(
        selected: selected,
        button: true,
        label: tab.label,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(10),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 14, vertical: 11),
              decoration: BoxDecoration(
                color: selected ? scheme.primary.withValues(alpha: 0.1) : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(tab.icon, size: 18, color: selected ? scheme.primary : scheme.onSurfaceVariant),
                  if (!compact) ...[
                    const SizedBox(width: 7),
                    Text(
                      tab.label,
                      style: TextStyle(
                        color: selected ? scheme.onSurface : scheme.onSurfaceVariant,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DropOverlay extends StatelessWidget {
  const _DropOverlay();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Positioned.fill(
      child: ColoredBox(
        color: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.96),
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(28),
            constraints: const BoxConstraints(maxWidth: 520),
            padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 46),
            decoration: BoxDecoration(
              border: Border.all(color: scheme.primary, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.file_download_outlined, size: 52, color: scheme.primary),
                const SizedBox(height: 18),
                Text('Drop to share', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 7),
                Text('Your files will be ready for a nearby device.', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
