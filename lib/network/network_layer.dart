import 'dart:developer';
import 'dart:io';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:hader/app_config/app_config.dart';
import 'package:hader/app_config/secrets.dart';
import 'package:hader/helper/constant.dart';
import 'package:hader/network/mapper.dart';
import 'package:hader/network/network_logger.dart';
import 'package:hader/network/safe_json_transformer.dart';
import 'package:hader/utility/utility.dart';


enum ServerMethods { GET, POST, UPDATE, DELETE, PUT, PATCH }

class Network {
  static Network? _instance;
  static String? lang;
  static Dio _dio = Dio();
  bool isActiveUser = true;
  Network._private();

  factory Network() {
    if (_instance == null) {
      _dio.options.connectTimeout = Duration(seconds: 60);
      _dio.transformer = SafeJsonTransformer();
      _dio.interceptors.add(NetworkLogger.logger);

      if (kDebugMode) {
        (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
          final client = HttpClient();
          client.badCertificateCallback = (cert, host, port) => true;
          return client;
        };
      }

      _instance = Network._private();
    }
    return _instance!;
  }

  Future<dynamic> request(
      String endpoint, {
        body,
        String? baseUrl,
        Mapper? model,
        Map<String, dynamic>? query,
        Map<String, dynamic>? header,
        ServerMethods method = ServerMethods.GET,
      }) async {
    String? _token = null;

    _dio.options.headers = {
      'x-api-key': Secrets.apiKey,
      'source': '2',

      ...?header,
    };


    var check = await Connectivity().checkConnectivity();
    log("CONNECTIVITY NETWORK LAYER ${check} || CONDITION ${check.contains(ConnectivityResult.none)}");
    try {
      // if(check.contains(ConnectivityResult.none) == true) {
      //   if(method == ServerMethods.GET) {
      //     CustomNavigator.push(Routes.NO_INTERNET);
      //   } else {
      //     showToast(tr("checkInternet"));
      //   }
      //   throw Exception(tr("checkInternet"));
      //   // CustomNavigator.push(Routes.NO_INTERNET);
      //   // showToast(tr("checkInternet"));
      // } else {

      if (body is FormData) {
        log('========== MULTIPART DEBUG ==========');
        log('Fields: ${body.fields}');
        log('Files count: ${body.files.length}');

        for (final file in body.files) {
          log(
            'FILE => field: ${file.key}, '
                'filename: ${file.value.filename}, '
                'contentType: ${file.value.contentType}',
          );
        }

        log('=====================================');
      }
      final response = await _dio.request(
        (baseUrl ?? AppConfig.BASE_URL) + endpoint,
        data: body,
        queryParameters: query,
        options: Options(
          method: method.name,
          contentType: body is FormData
              ? 'multipart/form-data'
              : null,
        ),
      );
      isActiveUser = true;
      log("RESPONSE STATUS ${response.statusCode}");
      if (model == null) {
        return response;
      } else {
        return Mapper(model, response.data);
      }
      // }
    } on SocketException catch (e) {
      cprint(
        "SocketException: ${e.address}",
        errorIn: (baseUrl ?? AppConfig.BASE_URL) + endpoint,
        label: "SocketException",
      );
      cprint("└------------------------------------------------------------------------------");
      cprint("================================================================================");
      rethrow;
    } on DioException catch (e) {

      log('========== DIO EXCEPTION ==========');
      log('Type: ${e.type}');
      log('Message: ${e.message}');
      log('Error: ${e.error}');
      log('Status Code: ${e.response?.statusCode}');
      log('Response Data: ${e.response?.data}');
      log('Response Headers: ${e.response?.headers}');
      log('Request URI: ${e.requestOptions.uri}');
      log('Request Headers: ${e.requestOptions.headers}');
      log('Request Content-Type: ${e.requestOptions.contentType}');
      log('===================================');

      if(e.response?.statusCode == 401) {
        // The bloc that made this call still runs its own
        // showToast(response.data?["message"] ?? "Failed to fetch ...")
        // right after this returns — without suppressing it, that generic
        // error toast floats on top of the login screen we're redirecting
        // to right now, even though the redirect itself already explains
        // what happened (session expired / unauthenticated).
        // suppressNextToast();
        // CustomNavigator.push(Routes.LOGIN, replace: true);
        // AppStorage.signOut();
      }
      cprint(
        "| Error: ${e.error}: ${e.response?.toString()}",
        errorIn: "${(baseUrl ?? AppConfig.BASE_URL) + endpoint}",
        label: "DioError",
      );
      // if(e.response?.statusCode == 401) {
      //   showCustomDialog(dialog: LoginDialog(
      //     message: e.response?.data["message"].toString().replaceAll("detail: ", ""),
      //   ));
      // }
      cprint("└------------------------------------------------------------------------------");
      cprint("================================================================================");
      if (model == null) {
        return e.response;
      } else {
        return Mapper(model, e.response?.data);
      }
    } catch (error) {
      cprint(
        "Unhandled Exception: $error",
        errorIn: (baseUrl ?? AppConfig.BASE_URL) + endpoint,
        label: "Unhandled Exception",
      );
      cprint("└------------------------------------------------------------------------------");
      cprint("================================================================================");
      rethrow;
    }
  }
}