import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_provider.dart';
import '../models/notice_dto.dart';

part 'notices_remote_ds.g.dart';

class NoticesRemoteDataSource {
  NoticesRemoteDataSource(this._dio);

  final Dio _dio;

  Future<NoticesResponseDto> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? const {'filter': 'unread'} : null,
    );
    return NoticesResponseDto.fromJson(response.data!);
  }

  Future<MarkReadResponseDto> markAsRead(String id) async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/$id/read');
    return MarkReadResponseDto.fromJson(response.data!);
  }

  Future<MarkAllReadResponseDto> markAllAsRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return MarkAllReadResponseDto.fromJson(response.data!);
  }
}

@Riverpod(keepAlive: true)
NoticesRemoteDataSource noticesRemoteDataSource(Ref ref) {
  return NoticesRemoteDataSource(ref.watch(dioProvider));
}
