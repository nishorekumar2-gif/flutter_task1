import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_task1/dashboard/home_notifier.dart';
import 'package:flutter_task1/dashboard/home_state.dart';
import 'package:flutter_task1/dashboard/navigation_config.dart';

/// Single Responsibility: builds home scaffold and bottom nav only.
/// Open/Closed: new tabs come from [NavigationConfig], not hardcoded here.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);
    final notifier = ref.read(homeProvider.notifier);

    return Scaffold(
      body: IndexedStack(
        index: state.pageId,
        children: NavigationConfig.pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: state.pageId,
        onTap: notifier.updatePageId,
        items: NavigationConfig.bottomNavItems,
      ),
    );
  }
}
