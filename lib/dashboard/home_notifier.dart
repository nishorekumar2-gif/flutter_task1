import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_task1/dashboard/home_state.dart';

/// Single Responsibility: manages home/dashboard UI state (page index, user name).
class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier() : super(const HomeState());

  void updatePageId(int pageId) {
    state = state.copyWith(pageId: pageId);
  }

  void updateUserName(String? username) {
    state = state.copyWith(userName: username);
  }
}

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  return HomeNotifier();
});
