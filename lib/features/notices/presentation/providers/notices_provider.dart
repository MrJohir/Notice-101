import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/notices_repository_impl.dart';
import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';

part 'notices_provider.g.dart';

enum NoticeFilter { all, unread, exams, classes }

class NoticesViewState {
  const NoticesViewState({
    required this.notices,
    required this.filter,
    this.expandedId,
    this.pendingIds = const {},
    this.isRefreshing = false,
  });

  final List<Notice> notices;
  final NoticeFilter filter;
  final String? expandedId;
  final Set<String> pendingIds;
  final bool isRefreshing;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get visibleNotices {
    return switch (filter) {
      NoticeFilter.all => notices,
      NoticeFilter.unread => notices.where((n) => !n.isRead).toList(),
      NoticeFilter.exams =>
        notices.where((n) => n.category == NoticeCategory.exams).toList(),
      NoticeFilter.classes =>
        notices.where((n) => n.category == NoticeCategory.classes).toList(),
    };
  }

  NoticesViewState copyWith({
    List<Notice>? notices,
    NoticeFilter? filter,
    String? expandedId,
    bool clearExpanded = false,
    Set<String>? pendingIds,
    bool? isRefreshing,
  }) {
    return NoticesViewState(
      notices: notices ?? this.notices,
      filter: filter ?? this.filter,
      expandedId: clearExpanded ? null : (expandedId ?? this.expandedId),
      pendingIds: pendingIds ?? this.pendingIds,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

@riverpod
class NoticesController extends _$NoticesController {
  NoticesRepository get _repository => ref.read(noticesRepositoryProvider);

  NoticesViewState? get _current => state.asData?.value;

  @override
  Future<NoticesViewState> build() async {
    final page = await _repository.fetchNotices();
    return NoticesViewState(notices: page.notices, filter: NoticeFilter.all);
  }

  Future<void> refresh() async {
    final current = _current;
    if (current != null) {
      state = AsyncData(current.copyWith(isRefreshing: true));
    }

    state = await AsyncValue.guard(() async {
      final page = await _repository.fetchNotices();
      return NoticesViewState(
        notices: page.notices,
        filter: current?.filter ?? NoticeFilter.all,
        expandedId: current?.expandedId,
      );
    });
  }

  void setFilter(NoticeFilter filter) {
    final current = _current;
    if (current == null) return;
    state = AsyncData(current.copyWith(filter: filter));
  }

  Future<bool> onNoticeTap(String id) async {
    final current = _current;
    if (current == null) return true;

    final alreadyExpanded = current.expandedId == id;
    final next = current.copyWith(
      expandedId: alreadyExpanded ? null : id,
      clearExpanded: alreadyExpanded,
    );
    state = AsyncData(next);

    Notice? notice;
    for (final item in next.notices) {
      if (item.id == id) {
        notice = item;
        break;
      }
    }
    if (notice == null || notice.isRead || next.pendingIds.contains(id)) {
      return true;
    }

    return _markAsRead(id);
  }

  Future<bool> retryMarkAsRead(String id) => _markAsRead(id);

  Future<bool> _markAsRead(String id) async {
    final current = _current;
    if (current == null) return true;
    if (current.pendingIds.contains(id)) return true;

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index < 0) return true;

    final notice = current.notices[index];
    if (notice.isRead) return true;

    final optimistic = [...current.notices];
    optimistic[index] = notice.copyWith(isRead: true);
    state = AsyncData(
      current.copyWith(
        notices: optimistic,
        pendingIds: {...current.pendingIds, id},
      ),
    );

    try {
      await _repository.markAsRead(id);
      final latest = _current!;
      state = AsyncData(
        latest.copyWith(
          pendingIds: Set<String>.from(latest.pendingIds)..remove(id),
        ),
      );
      return true;
    } catch (_) {
      final latest = _current!;
      final rollback = [...latest.notices];
      final rollbackIndex = rollback.indexWhere((n) => n.id == id);
      if (rollbackIndex >= 0) {
        rollback[rollbackIndex] = rollback[rollbackIndex].copyWith(
          isRead: false,
        );
      }
      state = AsyncData(
        latest.copyWith(
          notices: rollback,
          pendingIds: Set<String>.from(latest.pendingIds)..remove(id),
        ),
      );
      return false;
    }
  }

  Future<bool> markAllRead() async {
    final current = _current;
    if (current == null) return true;
    if (current.unreadCount == 0) return true;
    if (current.pendingIds.contains('__all__')) return true;

    final previous = current.notices;
    final optimistic = previous
        .map((n) => n.copyWith(isRead: true))
        .toList(growable: false);

    state = AsyncData(
      current.copyWith(
        notices: optimistic,
        pendingIds: {...current.pendingIds, '__all__'},
      ),
    );

    try {
      await _repository.markAllAsRead();
      final latest = _current!;
      state = AsyncData(
        latest.copyWith(
          pendingIds: Set<String>.from(latest.pendingIds)..remove('__all__'),
        ),
      );
      return true;
    } catch (_) {
      final latest = _current!;
      state = AsyncData(
        latest.copyWith(
          notices: previous,
          pendingIds: Set<String>.from(latest.pendingIds)..remove('__all__'),
        ),
      );
      return false;
    }
  }
}
