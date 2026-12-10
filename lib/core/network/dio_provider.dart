import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../debug/debug_flags.dart';
import '../storage/read_flags_storage.dart';
import '../../features/notices/data/datasources/mock_notices_interceptor.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://mock.notice101.local',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  dio.interceptors.add(
    MockNoticesInterceptor(
      assetBundle: rootBundle,
      readFlagsStorage: ref.watch(readFlagsStorageProvider),
      debugFlags: ref.watch(debugFlagsStoreProvider),
    ),
  );

  return dio;
}
