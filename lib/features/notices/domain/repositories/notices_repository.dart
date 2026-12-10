import '../entities/notice.dart';

abstract class NoticesRepository {
  Future<NoticesPage> fetchNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<int> markAllAsRead();
}
