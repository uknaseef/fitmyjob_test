import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import '../../res/constants/app_constants.dart';
import '../../utils/helpers/common_fuctions.dart';

class NetworkServices {
  static const kConnectTimeOut = Duration(milliseconds: 60000);
  static const kReceiveTimeOut = Duration(milliseconds: 60000);

  var logger = Logger(
    printer: PrettyPrinter(methodCount: 0, colors: true),
    level: Level.debug,
    output: ConsoleOutput(),
  );

  Future<Response> getRequest({
    required String endPoint,
    Map<String, dynamic>? parameters,
    bool isFromAuth = false,
  }) async {
    if (!(await isInternetAvailable())) {
      logger.w('No Internet Available');
    }

    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        receiveDataWhenStatusError: true,
        headers: {"Content-Type": "application/json"},
      ),
    );

    try {
      logger.w(
        'GET Request Initiated',
        stackTrace: StackTrace.empty,
        time: null,
      );
      logger.d(
        'URL: ${dio.options.baseUrl}$endPoint',
        stackTrace: StackTrace.empty,
        time: null,
      );

      Response response = await dio
          .get(endPoint, data: parameters)
          .timeout(
            kReceiveTimeOut,
            onTimeout: () {
              logger.e('⏳ Request Timed Out');
              throw DioException(
                requestOptions: RequestOptions(path: endPoint),
                error: 'Request Timed Out',
                type: DioExceptionType.receiveTimeout,
              );
            },
          );

      logger.i('Response Received - Status: ${response.statusCode}');
      log('Response Data: ${response.data}');

      return response;
    } on DioException catch (error) {
      logger.e('Dio Error - Status: ${error.response?.statusCode}');
      logger.e('Error Data: ${error.response?.data}');
    } catch (e) {
      logger.e('Unexpected Error: $e');
      throw Exception('Unexpected Error: $e');
    }

    throw Exception('Execution reached an unexpected state.');
  }
}
