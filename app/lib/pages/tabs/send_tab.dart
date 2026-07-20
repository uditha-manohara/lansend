import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lansend_app/config/theme.dart';
import 'package:lansend_app/model/send_mode.dart';
import 'package:lansend_app/pages/selected_files_page.dart';
import 'package:lansend_app/pages/tabs/send_tab_vm.dart';
import 'package:lansend_app/pages/troubleshoot_page.dart';
import 'package:lansend_app/provider/animation_provider.dart';
import 'package:lansend_app/provider/network/nearby_devices_provider.dart';
import 'package:lansend_app/provider/network/scan_facade.dart';
import 'package:lansend_app/provider/selection/selected_sending_files_provider.dart';
import 'package:lansend_app/provider/settings_provider.dart';
import 'package:lansend_app/util/device_type_ext.dart';
import 'package:lansend_app/util/favorites.dart';
import 'package:lansend_app/util/file_size_helper.dart';
import 'package:lansend_app/util/native/file_picker.dart';
import 'package:lansend_app/widget/dialogs/add_file_dialog.dart';
import 'package:lansend_app/widget/file_thumbnail.dart';
import 'package:lansend_app/widget/lansend_logo.dart';
import 'package:lansend_app/widget/lansend_ui.dart';
import 'package:localsend_isolates/model/device.dart';
import 'package:refena_flutter/refena_flutter.dart';
import 'package:routerino/routerino.dart';

final _shareOptions = FilePickerOption.getOptionsForPlatform();

class SendTab extends StatelessWidget {
  const SendTab();

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder(
      provider: (ref) => sendTabVmProvider,
      init: (context) async => context.global.dispatchAsync(SendTabInitAction(context)), // ignore: discarded_futures
      builder: (context, vm) {
        final deviceList = vm.nearbyDevices.toList(growable: false);
        final settings = context.watch(settingsProvider);
        final scanning = context.ref.watch(
          nearbyDevicesProvider.select((state) => state.runningFavoriteScan || state.runningIps.isNotEmpty),
        );

        Future<void> openShareShelf() async {
          await showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            showDragHandle: true,
            builder: (sheetContext) => SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.viewInsetsOf(sheetContext).bottom + 16),
                child: SingleChildScrollView(child: _ShareShelf(vm: vm)),
              ),
            ),
          );
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 720;
            final compactHeader = !wide || constraints.maxHeight < 430;
            final horizontalPadding = wide ? 26.0 : 12.0;

            return Padding(
              padding: EdgeInsets.fromLTRB(horizontalPadding, 14, horizontalPadding, 14),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _NearbyHeading(
                        compact: compactHeader,
                        deviceCount: deviceList.length,
                        scanning: scanning,
                        onScan: () async {
                          context.redux(nearbyDevicesProvider).dispatch(ClearFoundDevicesAction());
                          await context.global.dispatchAsync(StartSmartScan(forceLegacy: true));
                        },
                        onSavedDevices: () async => vm.onTapFavorite(context),
                        onOtherDevice: () async => vm.onTapAddress(context),
                        onHelp: () async => context.push(() => const TroubleshootPage()),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: wide
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Expanded(
                                    child: _RadarSurface(
                                      devices: deviceList,
                                      alias: settings.alias,
                                      scanning: scanning,
                                      vm: vm,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  SizedBox(width: 310, child: _ShareShelf(vm: vm)),
                                ],
                              )
                            : Stack(
                                children: [
                                  Positioned.fill(
                                    child: _RadarSurface(
                                      devices: deviceList,
                                      alias: settings.alias,
                                      scanning: scanning,
                                      vm: vm,
                                      showEmptyHint: false,
                                    ),
                                  ),
                                  Positioned(
                                    right: 14,
                                    bottom: 14,
                                    child: FilledButton.icon(
                                      onPressed: openShareShelf,
                                      icon: Icon(vm.selectedFiles.isEmpty ? Icons.add_rounded : Icons.check_rounded),
                                      label: Text(
                                        vm.selectedFiles.isEmpty
                                            ? 'Choose items'
                                            : '${vm.selectedFiles.length} ${vm.selectedFiles.length == 1 ? 'item' : 'items'} ready',
                                      ),
                                    ),
                                  ),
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
      },
    );
  }
}

class _NearbyHeading extends StatelessWidget {
  final bool compact;
  final int deviceCount;
  final bool scanning;
  final Future<void> Function() onScan;
  final Future<void> Function() onSavedDevices;
  final Future<void> Function() onOtherDevice;
  final Future<void> Function() onHelp;

  const _NearbyHeading({
    required this.compact,
    required this.deviceCount,
    required this.scanning,
    required this.onScan,
    required this.onSavedDevices,
    required this.onOtherDevice,
    required this.onHelp,
  });

  @override
  Widget build(BuildContext context) {
    final countLabel = scanning
        ? 'Looking nearby…'
        : deviceCount == 0
        ? 'Looking for devices'
        : '$deviceCount ${deviceCount == 1 ? 'device' : 'devices'} ready';

    if (compact) {
      return Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nearby', style: Theme.of(context).textTheme.titleLarge),
                Text(countLabel, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Scan again',
            onPressed: scanning ? null : onScan,
            icon: scanning
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.refresh_rounded),
          ),
          IconButton(tooltip: 'Saved devices', onPressed: onSavedDevices, icon: const Icon(Icons.bookmark_outline_rounded)),
          IconButton(tooltip: 'Other device', onPressed: onOtherDevice, icon: const Icon(Icons.add_link_rounded)),
          IconButton(tooltip: 'Help', onPressed: onHelp, icon: const Icon(Icons.help_outline_rounded)),
        ],
      );
    }

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 12,
      spacing: 10,
      children: [
        SizedBox(
          width: compact ? double.infinity : 330,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nearby', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text(countLabel, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
        if (!compact) const SizedBox(width: 14),
        OutlinedButton.icon(
          onPressed: scanning ? null : onScan,
          icon: scanning
              ? const SizedBox(width: 17, height: 17, child: CircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.refresh_rounded, size: 19),
          label: const Text('Scan again'),
        ),
        TextButton.icon(
          onPressed: onSavedDevices,
          icon: const Icon(Icons.bookmark_outline_rounded, size: 19),
          label: const Text('Saved devices'),
        ),
        TextButton.icon(
          onPressed: onOtherDevice,
          icon: const Icon(Icons.add_link_rounded, size: 19),
          label: const Text('Other device'),
        ),
        IconButton(tooltip: 'Help', onPressed: onHelp, icon: const Icon(Icons.help_outline_rounded)),
      ],
    );
  }
}

class _RadarSurface extends StatelessWidget {
  final List<Device> devices;
  final String alias;
  final bool scanning;
  final SendTabVm vm;
  final bool showEmptyHint;

  const _RadarSurface({
    required this.devices,
    required this.alias,
    required this.scanning,
    required this.vm,
    this.showEmptyHint = true,
  });

  @override
  Widget build(BuildContext context) {
    final favorites = vm.favoriteDevices;
    final animations = context.ref.watch(animationProvider);
    return LANSendPanel(
      padding: const EdgeInsets.all(10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return _NearbyRadar(
            width: constraints.maxWidth,
            height: constraints.maxHeight,
            devices: devices,
            alias: alias,
            searching: scanning,
            animate: animations,
            showEmptyHint: showEmptyHint,
            isFavorite: (device) => favorites.findDevice(device) != null,
            displayName: (device) => favorites.findDevice(device)?.alias ?? device.alias,
            onTap: (device) async {
              if (vm.sendMode == SendMode.multiple) {
                await vm.onTapDeviceMultiSend(context, device);
              } else {
                await vm.onTapDevice(context, device);
              }
            },
            onFavoriteTap: (device) async => vm.onToggleFavorite(context, device),
          );
        },
      ),
    );
  }
}

class _NearbyRadar extends StatefulWidget {
  final double width;
  final double height;
  final List<Device> devices;
  final String alias;
  final bool searching;
  final bool animate;
  final bool showEmptyHint;
  final bool Function(Device device) isFavorite;
  final String Function(Device device) displayName;
  final Future<void> Function(Device device) onTap;
  final Future<void> Function(Device device) onFavoriteTap;

  const _NearbyRadar({
    required this.width,
    required this.height,
    required this.devices,
    required this.alias,
    required this.searching,
    required this.animate,
    required this.showEmptyHint,
    required this.isFavorite,
    required this.displayName,
    required this.onTap,
    required this.onFavoriteTap,
  });

  @override
  State<_NearbyRadar> createState() => _NearbyRadarState();
}

class _NearbyRadarState extends State<_NearbyRadar> with SingleTickerProviderStateMixin {
  late final AnimationController _sweep;

  @override
  void initState() {
    super.initState();
    _sweep = AnimationController(vsync: this, duration: const Duration(seconds: 4));
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant _NearbyRadar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.searching != widget.searching || oldWidget.animate != widget.animate) {
      _syncAnimation();
    }
  }

  void _syncAnimation() {
    if (widget.searching && widget.animate) {
      unawaited(_sweep.repeat());
    } else {
      _sweep.stop();
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final side = math.min(widget.width, widget.height);
    final center = Offset(widget.width / 2, widget.height / 2);
    final radius = side * 0.37;
    final visible = widget.devices.take(10).toList(growable: false);

    return ClipRRect(
      borderRadius: BorderRadius.circular(LANSendRadii.card - 5),
      child: AnimatedBuilder(
        animation: _sweep,
        builder: (context, _) {
          return Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _RadarPainter(
                    color: scheme.primary,
                    outline: scheme.outline,
                    sweep: _sweep.value,
                    searching: widget.searching,
                  ),
                ),
              ),
              for (var i = 0; i < visible.length; i++)
                _positionedDevice(
                  context,
                  device: visible[i],
                  index: i,
                  total: visible.length,
                  center: center,
                  radius: radius,
                ),
              Positioned(
                left: center.dx - 54,
                top: center.dy - 58,
                child: _LocalNode(alias: widget.alias),
              ),
              if (visible.isEmpty && !widget.searching && widget.showEmptyHint)
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 24,
                  child: Text(
                    'Keep LANSend open on your other device.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              if (widget.devices.length > visible.length)
                Positioned(
                  right: 14,
                  bottom: 12,
                  child: Text('+${widget.devices.length - visible.length} more', style: Theme.of(context).textTheme.bodySmall),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _positionedDevice(
    BuildContext context, {
    required Device device,
    required int index,
    required int total,
    required Offset center,
    required double radius,
  }) {
    final offsetAngle = total == 1 ? -math.pi / 4 : -math.pi / 2;
    final angle = offsetAngle + (math.pi * 2 * index / math.max(total, 1));
    final ringFactor = index.isEven ? 1.0 : 0.72;
    final point = center + Offset(math.cos(angle), math.sin(angle)) * radius * ringFactor;
    const nodeWidth = 92.0;
    const nodeHeight = 82.0;
    final left = (point.dx - nodeWidth / 2).clamp(4.0, widget.width - nodeWidth - 4).toDouble();
    final top = (point.dy - nodeHeight / 2).clamp(4.0, widget.height - nodeHeight - 4).toDouble();

    return Positioned(
      left: left,
      top: top,
      width: nodeWidth,
      height: nodeHeight,
      child: _RadarDeviceNode(
        device: device,
        name: widget.displayName(device),
        favorite: widget.isFavorite(device),
        onTap: () async => widget.onTap(device),
        onLongPress: () async => widget.onFavoriteTap(device),
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  final Color color;
  final Color outline;
  final double sweep;
  final bool searching;

  const _RadarPainter({required this.color, required this.outline, required this.sweep, required this.searching});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = math.min(size.width, size.height) * 0.43;
    final grid = Paint()
      ..color = outline.withValues(alpha: 0.58)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (final factor in [0.34, 0.67, 1.0]) {
      canvas.drawCircle(center, radius * factor, grid);
    }
    canvas.drawLine(Offset(center.dx - radius, center.dy), Offset(center.dx + radius, center.dy), grid);
    canvas.drawLine(Offset(center.dx, center.dy - radius), Offset(center.dx, center.dy + radius), grid);

    if (searching) {
      final angle = sweep * math.pi * 2 - math.pi / 2;
      final sweepPaint = Paint()
        ..shader = SweepGradient(
          startAngle: angle - 0.55,
          endAngle: angle,
          colors: [color.withValues(alpha: 0), color.withValues(alpha: 0.18)],
        ).createShader(Rect.fromCircle(center: center, radius: radius));
      canvas.drawCircle(center, radius, sweepPaint);
      canvas.drawLine(
        center,
        center + Offset(math.cos(angle), math.sin(angle)) * radius,
        Paint()
          ..color = color.withValues(alpha: 0.62)
          ..strokeWidth = 1.4,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RadarPainter oldDelegate) {
    return oldDelegate.sweep != sweep || oldDelegate.searching != searching || oldDelegate.color != color || oldDelegate.outline != outline;
  }
}

class _LocalNode extends StatelessWidget {
  final String alias;

  const _LocalNode({required this.alias});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 108,
      child: Column(
        children: [
          Container(
            width: 76,
            height: 76,
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              shape: BoxShape.circle,
              border: Border.all(color: scheme.primary, width: 2),
              boxShadow: [BoxShadow(color: scheme.primary.withValues(alpha: 0.16), blurRadius: 24)],
            ),
            child: const LANSendLogo(withText: false, size: 48),
          ),
          const SizedBox(height: 7),
          Text(
            alias,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
          Text('This device', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10)),
        ],
      ),
    );
  }
}

class _RadarDeviceNode extends StatefulWidget {
  final Device device;
  final String name;
  final bool favorite;
  final Future<void> Function() onTap;
  final Future<void> Function() onLongPress;

  const _RadarDeviceNode({
    required this.device,
    required this.name,
    required this.favorite,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  State<_RadarDeviceNode> createState() => _RadarDeviceNodeState();
}

class _RadarDeviceNodeState extends State<_RadarDeviceNode> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: 'Send to ${widget.name}',
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: _hovered ? 54 : 50,
                height: _hovered ? 54 : 50,
                decoration: BoxDecoration(
                  color: _hovered ? scheme.primary : scheme.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: _hovered ? scheme.primary : scheme.outline),
                  boxShadow: _hovered ? [BoxShadow(color: scheme.primary.withValues(alpha: 0.24), blurRadius: 18)] : null,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(widget.device.deviceType.icon, size: 23, color: _hovered ? scheme.onPrimary : scheme.primary),
                    if (widget.favorite)
                      Positioned(
                        top: 1,
                        right: 1,
                        child: Icon(Icons.bookmark_rounded, size: 13, color: _hovered ? scheme.onPrimary : scheme.primary),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 5),
              Text(
                widget.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShareShelf extends StatelessWidget {
  final SendTabVm vm;

  const _ShareShelf({required this.vm});

  @override
  Widget build(BuildContext context) {
    return LANSendPanel(
      emphasized: vm.selectedFiles.isNotEmpty,
      padding: const EdgeInsets.all(20),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: vm.selectedFiles.isEmpty ? const _EmptyShareShelf() : _ReadyShareShelf(vm: vm),
      ),
    );
  }
}

class _EmptyShareShelf extends StatelessWidget {
  const _EmptyShareShelf();

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('empty-share-shelf'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('What would you like to send?', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 7),
        Text('Choose something, then tap a device on the radar.', style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 50,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: _shareOptions.length,
          itemBuilder: (context, index) {
            final option = _shareOptions[index];
            return OutlinedButton.icon(
              onPressed: () async => context.global.dispatchAsync(PickFileAction(option: option, context: context)),
              icon: Icon(option.icon, size: 19),
              label: Text(option.label, maxLines: 1, overflow: TextOverflow.ellipsis),
            );
          },
        ),
        const SizedBox(height: 12),
        Text('You can also drop files anywhere in this window.', style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _ReadyShareShelf extends StatelessWidget {
  final SendTabVm vm;

  const _ReadyShareShelf({required this.vm});

  @override
  Widget build(BuildContext context) {
    final ref = context.ref;
    final totalSize = vm.selectedFiles.fold<int>(0, (total, file) => total + file.size);
    return Column(
      key: const ValueKey('ready-share-shelf'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text('Ready to send', style: Theme.of(context).textTheme.titleLarge)),
            IconButton(
              tooltip: 'Clear',
              onPressed: () => ref.redux(selectedSendingFilesProvider).dispatch(ClearSelectionAction()),
              icon: const Icon(Icons.close_rounded),
            ),
          ],
        ),
        Text(
          '${vm.selectedFiles.length} ${vm.selectedFiles.length == 1 ? 'item' : 'items'} · ${totalSize.asReadableFileSize}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: defaultThumbnailSize,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: math.min(vm.selectedFiles.length, 5),
            separatorBuilder: (context, index) => const SizedBox(width: 8),
            itemBuilder: (context, index) => SmartFileThumbnail.fromCrossFile(vm.selectedFiles[index]),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () async {
                  if (_shareOptions.length == 1) {
                    await ref.global.dispatchAsync(PickFileAction(option: _shareOptions.first, context: context));
                  } else {
                    await AddFileDialog.open(context: context, options: _shareOptions);
                  }
                },
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add more'),
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () async => context.push(() => const SelectedFilesPage()),
              child: const Text('Review'),
            ),
          ],
        ),
        const Divider(height: 18),
        _SendStyleControl(vm: vm),
      ],
    );
  }
}

class _SendStyleControl extends StatelessWidget {
  final SendTabVm vm;

  const _SendStyleControl({required this.vm});

  @override
  Widget build(BuildContext context) {
    final currentLabel = switch (vm.sendMode) {
      SendMode.single => 'One device',
      SendMode.multiple => 'Several devices',
      SendMode.link => 'Share a link',
    };
    return PopupMenuButton<SendMode>(
      onSelected: (mode) async => vm.onTapSendMode(context, mode),
      itemBuilder: (context) => const [
        PopupMenuItem(value: SendMode.single, child: Text('Send to one device')),
        PopupMenuItem(value: SendMode.multiple, child: Text('Send to several devices')),
        PopupMenuItem(value: SendMode.link, child: Text('Share with a link')),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).colorScheme.outline),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            const Icon(Icons.people_outline_rounded, size: 19),
            const SizedBox(width: 9),
            Expanded(child: Text(currentLabel)),
            const Icon(Icons.expand_more_rounded, size: 19),
          ],
        ),
      ),
    );
  }
}
