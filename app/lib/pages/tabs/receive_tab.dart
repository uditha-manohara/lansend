import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lansend_app/pages/receive_history_page.dart';
import 'package:lansend_app/pages/tabs/receive_tab_vm.dart';
import 'package:lansend_app/provider/animation_provider.dart';
import 'package:lansend_app/widget/lansend_logo.dart';
import 'package:lansend_app/widget/lansend_ui.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

enum _SaveChoice { ask, savedDevices, everyone }

class ReceiveTab extends StatelessWidget {
  const ReceiveTab();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch(receiveTabVmProvider);
    final online = vm.serverState != null;

    Future<void> showSavingPreference() async {
      await showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (sheetContext) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
            child: _SavingPreference(vm: vm),
          ),
        ),
      );
    }

    Future<void> showConnectionDetails() async {
      await showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        builder: (sheetContext) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
            child: _ConnectionDetails(vm: vm),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 720;
        final compact = constraints.maxWidth < 560 || constraints.maxHeight < 430;
        final padding = wide ? 26.0 : 14.0;

        return Padding(
          padding: EdgeInsets.fromLTRB(padding, 14, padding, 14),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1040),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Inbox', style: compact ? Theme.of(context).textTheme.titleLarge : Theme.of(context).textTheme.headlineMedium),
                            Text(
                              'Ready when another device sends to you.',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      if (compact)
                        IconButton(
                          tooltip: 'Past transfers',
                          onPressed: () async => context.push(() => const ReceiveHistoryPage()),
                          icon: const Icon(Icons.schedule_rounded),
                        )
                      else
                        TextButton.icon(
                          onPressed: () async => context.push(() => const ReceiveHistoryPage()),
                          icon: const Icon(Icons.schedule_rounded, size: 19),
                          label: const Text('Past transfers'),
                        ),
                      IconButton(
                        key: const ValueKey('info-btn'),
                        tooltip: 'Connection details',
                        onPressed: showConnectionDetails,
                        icon: const Icon(Icons.info_outline_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: wide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: _ReadyPanel(vm: vm, online: online, compact: compact),
                              ),
                              const SizedBox(width: 16),
                              SizedBox(width: 330, child: _SavingPreference(vm: vm)),
                            ],
                          )
                        : Column(
                            children: [
                              Expanded(
                                child: _ReadyPanel(vm: vm, online: online, compact: true),
                              ),
                              const SizedBox(height: 10),
                              _SavingSummaryButton(vm: vm, onPressed: showSavingPreference),
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ReadyPanel extends StatelessWidget {
  final ReceiveTabVm vm;
  final bool online;
  final bool compact;

  const _ReadyPanel({required this.vm, required this.online, required this.compact});

  @override
  Widget build(BuildContext context) {
    return LANSendPanel(
      emphasized: online,
      padding: EdgeInsets.symmetric(horizontal: compact ? 18 : 32, vertical: compact ? 18 : 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer(
            builder: (context, ref) => _ReadyMark(
              online: online,
              animate: ref.watch(animationProvider),
              compact: compact,
            ),
          ),
          SizedBox(height: compact ? 14 : 20),
          Text(
            online ? 'Ready to receive' : 'Not available right now',
            textAlign: TextAlign.center,
            style: compact ? Theme.of(context).textTheme.titleLarge : Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            online ? 'Visible as “${vm.serverState?.alias ?? vm.aliasSettings}”' : 'Check your connection, then try again.',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _SavingSummaryButton extends StatelessWidget {
  final ReceiveTabVm vm;
  final VoidCallback onPressed;

  const _SavingSummaryButton({required this.vm, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final label = vm.quickSaveSettings
        ? 'Save directly'
        : vm.quickSaveFromFavoritesSettings
        ? 'Saved devices'
        : 'Ask me before saving';
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.save_alt_rounded),
      label: Text('When something arrives · $label'),
    );
  }
}

class _ReadyMark extends StatefulWidget {
  final bool online;
  final bool animate;
  final bool compact;

  const _ReadyMark({required this.online, required this.animate, required this.compact});

  @override
  State<_ReadyMark> createState() => _ReadyMarkState();
}

class _ReadyMarkState extends State<_ReadyMark> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _sync();
  }

  @override
  void didUpdateWidget(covariant _ReadyMark oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.online != widget.online || oldWidget.animate != widget.animate) {
      _sync();
    }
  }

  void _sync() {
    if (widget.online && widget.animate) {
      unawaited(_controller.repeat(reverse: true));
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final size = widget.compact ? 94.0 : 126.0;
        return Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(widget.compact ? 18 : 25),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Theme.of(context).scaffoldBackgroundColor,
            border: Border.all(
              color: widget.online ? scheme.primary.withValues(alpha: 0.65 + _controller.value * 0.25) : scheme.outline,
              width: 2,
            ),
            boxShadow: widget.online ? [BoxShadow(color: scheme.primary.withValues(alpha: 0.08 + _controller.value * 0.08), blurRadius: 34)] : null,
          ),
          child: const LANSendLogo(withText: false, size: 76),
        );
      },
    );
  }
}

class _SavingPreference extends StatelessWidget {
  final ReceiveTabVm vm;

  const _SavingPreference({required this.vm});

  @override
  Widget build(BuildContext context) {
    final selected = vm.quickSaveSettings
        ? _SaveChoice.everyone
        : vm.quickSaveFromFavoritesSettings
        ? _SaveChoice.savedDevices
        : _SaveChoice.ask;

    return LANSendPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('When something arrives', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 6),
          Text('Choose whether LANSend should ask before saving.', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 18),
          SegmentedButton<_SaveChoice>(
            direction: Axis.vertical,
            showSelectedIcon: false,
            selected: {selected},
            onSelectionChanged: (choices) async {
              final choice = choices.first;
              if (choice == _SaveChoice.ask) {
                await vm.onSetQuickSave(context, false);
                if (context.mounted) await vm.onSetQuickSaveFromFavorites(context, false);
              } else if (choice == _SaveChoice.savedDevices) {
                await vm.onSetQuickSave(context, false);
                if (context.mounted) await vm.onSetQuickSaveFromFavorites(context, true);
              } else {
                await vm.onSetQuickSaveFromFavorites(context, false);
                if (context.mounted) await vm.onSetQuickSave(context, true);
              }
            },
            segments: const [
              ButtonSegment(value: _SaveChoice.ask, icon: Icon(Icons.chat_bubble_outline_rounded), label: Text('Ask me')),
              ButtonSegment(value: _SaveChoice.savedDevices, icon: Icon(Icons.bookmark_outline_rounded), label: Text('Saved devices')),
              ButtonSegment(value: _SaveChoice.everyone, icon: Icon(Icons.save_alt_rounded), label: Text('Save directly')),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConnectionDetails extends StatelessWidget {
  final ReceiveTabVm vm;

  const _ConnectionDetails({required this.vm});

  @override
  Widget build(BuildContext context) {
    return LANSendPanel(
      key: const ValueKey('connection-details'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Connection details', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 14),
          _Detail(label: 'Device name', value: vm.serverState?.alias ?? vm.aliasSettings),
          _Detail(label: 'Port', value: vm.serverState?.port.toString() ?? 'Unavailable'),
          _Detail(label: 'Addresses', value: vm.localIps.isEmpty ? 'Unavailable' : vm.localIps.join(', ')),
        ],
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  final String label;
  final String value;

  const _Detail({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 110, child: Text(label, style: Theme.of(context).textTheme.bodySmall)),
          Expanded(
            child: SelectableText(value, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}
