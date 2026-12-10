import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/repositories/notices_repository.dart';
import '../datasources/notices_remote_ds.dart';

part 'notices_repository_impl.g.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  NoticesRepositoryImpl(this._remote);

  final NoticesRemoteDataSource _remote;

  @override
  Future<NoticesPage> fetchNotices({bool unreadOnly = false}) async {
    final response = await _remote.fetchNotices(unreadOnly: unreadOnly);
    return NoticesPage(
      serverTime: response.serverTime,
      notices: response.notices.map((dto) => dto.toEntity()).toList(),
    );
  }

  @override
  Future<void> markAsRead(String id) async {
    await _remote.markAsRead(id);
  }

  @override
  Future<int> markAllAsRead() async {
    final response = await _remote.markAllAsRead();
    return response.updated;
  }
}

@Riverpod(keepAlive: true)
NoticesRepository noticesRepository(Ref ref) {
  return NoticesRepositoryImpl(ref.watch(noticesRemoteDataSourceProvider));
}
