/// Single Responsibility: home/dashboard state shape only.
/// No UI types (Liskov-friendly, testable).
class HomeState {
  final String? userName;
  final int pageId;
  const HomeState({this.userName, this.pageId = 0});

  HomeState copyWith({String? userName, int? pageId}) {
    return HomeState(
      userName: userName ?? this.userName,
      pageId: pageId ?? this.pageId,
    );
  }
}
