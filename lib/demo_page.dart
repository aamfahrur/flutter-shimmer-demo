import 'dart:async';

import 'package:flutter/material.dart';

import 'contents/contents.dart';
import 'skeletons/skeletons.dart';
import 'widgets/skeleton.dart';

/// Empat demo skeleton dalam tab, dengan dua saklar:
/// - **Loading**: tampilkan skeleton atau konten asli.
/// - **Animasi shimmer**: hidupkan atau matikan efek kilau.
class DemoPage extends StatefulWidget {
  const DemoPage({
    super.key,
    required this.onToggleTheme,
    this.loadDuration = const Duration(seconds: 3),
  });

  final VoidCallback onToggleTheme;

  /// Lama loading awal sebelum konten muncul.
  final Duration loadDuration;

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  static const _tabs = ['Profil', 'List', 'Card', 'Produk'];

  bool _loading = true;
  bool _animate = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Simulasi request jaringan.
    _timer = Timer(widget.loadDuration, () {
      if (mounted) setState(() => _loading = false);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _body(int index) {
    if (!_loading) {
      return const [
        ProfileContent(),
        ListContent(),
        CardContent(),
        ProductGridContent(),
      ][index];
    }
    final skeleton = const [
      ProfileSkeleton(),
      ListSkeleton(),
      CardSkeleton(),
      ProductGridSkeleton(),
    ][index];
    return SkeletonShimmer(enabled: _animate, child: skeleton);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Shimmer Skeleton'),
          actions: [
            IconButton(
              tooltip: isDark ? 'Mode terang' : 'Mode gelap',
              icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: widget.onToggleTheme,
            ),
          ],
          bottom: TabBar(tabs: [for (final t in _tabs) Tab(text: t)]),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: SwitchListTile(
                      key: const Key('loading-switch'),
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Loading'),
                      value: _loading,
                      onChanged: (v) {
                        _timer?.cancel();
                        setState(() => _loading = v);
                      },
                    ),
                  ),
                  Expanded(
                    child: SwitchListTile(
                      key: const Key('animate-switch'),
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Animasi'),
                      value: _animate,
                      onChanged: (v) => setState(() => _animate = v),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: TabBarView(
                children: [for (var i = 0; i < _tabs.length; i++) _body(i)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
