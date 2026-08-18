import 'package:dio/dio.dart';

abstract class IHttpRequest {
  Future<dynamic> get({
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? header,
    ResponseType? responseType,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    Duration? connectTimeout,
  });

  Future<dynamic> post({
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? header,
    ResponseType? responseType,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    Duration? connectTimeout,
  });

  Future<dynamic> put({
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? header,
    ResponseType? responseType,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    Duration? connectTimeout,
  });

  Future<dynamic> patch({
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? header,
    ResponseType? responseType,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    Duration? connectTimeout,
  });

  Future<dynamic> delete({
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? header,
    ResponseType? responseType,
    Duration? sendTimeout,
    Duration? receiveTimeout,
    Duration? connectTimeout,
  });

  Future<dynamic> upload({
    required String method,
    required String path,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? header,
    void Function(int count, int total)? onSendProgress,
    CancelToken? cancelToken,
  });

  Future<dynamic> download({
    required String urlPath,
    required String savePath,
    Object? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? header,
    void Function(int count, int total)? onReceive,
    CancelToken? cancelToken,
  });
}
