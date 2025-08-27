import 'package:flutter/foundation.dart';
import 'package:book_store/core/utils/http/http_abstraction.dart';
import 'package:book_store/core/utils/http/http_interceptor.dart';
import 'package:book_store/config/route_config.dart';
import 'package:book_store/core/utils/locator.dart';
import 'package:book_store/core/navigation/router_service.dart';
import 'package:book_store/core/utils/internal_notification/notify_service.dart';

final List<Module<Object>> modules = [
  Module<RouterService>(
    builder: () => RouterService(supportedRoutes: routes),
    lazy: false,
  ),
  Module<NotifyService>(builder: NotifyService.new, lazy: false),
  Module<HttpAbstraction>(
    builder: () => HttpAbstraction(
      interceptors: [
        LoggingInterceptor(
          // Only log bodies in debug mode
          logBody: !kReleaseMode,
        ),
      ],
    ),
    lazy: true,
  ),
];
