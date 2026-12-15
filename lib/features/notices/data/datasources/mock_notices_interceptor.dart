import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../core/debug/debug_flags.dart';
import '../../../../core/storage/read_flags_storage.dart';

/// Brief requires ~5s so the skeleton loading state can be verified.
/// Override for demos/tests: `--dart-define=MOCK_API_DELAY_MS=500`
const mockApiDelay = Duration(
  milliseconds: int.fromEnvironment('MOCK_API_DELAY_MS', defaultValue: 5000),
);

class MockNoticesInterceptor extends Interceptor {
  MockNoticesInterceptor({
    required this.assetBundle,
    required this.readFlagsStorage,
    required this.debugFlags,
  });

  final AssetBundle assetBundle;
  final ReadFlagsStorage readFlagsStorage;
  final DebugFlagsStore debugFlags;

  List<Map<String, dynamic>>? _notices;
  bool _hydrated = false;

  Future<void> _ensureLoaded() async {
    if (_notices != null) return;

    final raw = await assetBundle.loadString('assets/mock/notices.json');
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = (decoded['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map(Map<String, dynamic>.from)
        .toList(growable: false);

    final persisted = readFlagsStorage.readIds();
    for (final notice in list) {
      final id = notice['id'] as String;
      if (persisted.contains(id)) {
        notice['is_read'] = true;
      }
    }

    _notices = list;
    _hydrated = true;
  }

  Future<void> _persistReads() async {
    if (!_hydrated || _notices == null) return;
    final ids = _notices!
        .where((n) => n['is_read'] == true)
        .map((n) => n['id'] as String)
        .toSet();
    await readFlagsStorage.saveReadIds(ids);
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      await Future<void>.delayed(mockApiDelay);
      await _ensureLoaded();

      final path = options.uri.path;
      final method = options.method.toUpperCase();

      if (method == 'GET' && path == '/notices') {
        if (debugFlags.consumeFailNextLoad()) {
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.connectionError,
              error: 'Simulated load failure',
              message: 'Simulated load failure',
            ),
          );
        }

        if (debugFlags.forceEmpty) {
          return handler.resolve(
            Response<dynamic>(
              requestOptions: options,
              statusCode: 200,
              data: {
                'server_time': DateTime.now().toIso8601String(),
                'notices': <Map<String, dynamic>>[],
              },
            ),
          );
        }

        final unreadOnly = options.queryParameters['filter'] == 'unread';
        final notices = _notices!
            .where((n) => !unreadOnly || n['is_read'] == false)
            .map(Map<String, dynamic>.from)
            .toList(growable: false);

        return handler.resolve(
          Response<dynamic>(
            requestOptions: options,
            statusCode: 200,
            data: {
              'server_time': DateTime.now().toIso8601String(),
              'notices': notices,
            },
          ),
        );
      }

      if (method == 'POST' && path == '/notices/read-all') {
        if (debugFlags.consumeFailNextSave()) {
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              error: 'Simulated save failure',
              message: 'Simulated save failure',
              response: Response(requestOptions: options, statusCode: 500),
            ),
          );
        }

        var updated = 0;
        for (final notice in _notices!) {
          if (notice['is_read'] != true) {
            notice['is_read'] = true;
            updated++;
          }
        }
        await _persistReads();

        return handler.resolve(
          Response<dynamic>(
            requestOptions: options,
            statusCode: 200,
            data: {'updated': updated},
          ),
        );
      }

      final markReadMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
      if (method == 'POST' && markReadMatch != null) {
        if (debugFlags.consumeFailNextSave()) {
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              error: 'Simulated save failure',
              message: 'Simulated save failure',
              response: Response(requestOptions: options, statusCode: 500),
            ),
          );
        }

        final id = markReadMatch.group(1)!;
        Map<String, dynamic>? notice;
        for (final item in _notices!) {
          if (item['id'] == id) {
            notice = item;
            break;
          }
        }

        if (notice == null) {
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.badResponse,
              response: Response(requestOptions: options, statusCode: 404),
              message: 'Notice not found',
            ),
          );
        }

        notice['is_read'] = true;
        await _persistReads();

        return handler.resolve(
          Response<dynamic>(
            requestOptions: options,
            statusCode: 200,
            data: {'id': id, 'is_read': true},
          ),
        );
      }

      return handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
          response: Response(requestOptions: options, statusCode: 404),
          message: 'Unhandled mock route: $method $path',
        ),
      );
    } catch (error, stackTrace) {
      return handler.reject(
        DioException(
          requestOptions: options,
          error: error,
          stackTrace: stackTrace,
          type: DioExceptionType.unknown,
        ),
      );
    }
  }
}
