import 'package:archi_flutter_riverpod/src/common/config/app_config.dart';

class Urls {
  static String get base => AppConfig.baseUrl;

  // ignore: library_private_types_in_public_api
  static UrlsData urls = UrlsData();
}

class UrlsData {
  String get login => "/auth/login";
  String get resetPassword => "/auth/reset-password";
  String get interventions => "/interventions";
  String get interventionsSearch => "/interventions/search";
  String get interventionsCount => "/interventions/count";
  String get synchro => "/interventions/sync";
  String get updateStatus => "/interventions/update-status";
  String get materialsAvailable => "/interventions/materials";
  String get ping => "/ping";
  String get timesheet => "/create-timesheet";

  String interventionById(String id) => "/interventions/$id";
}
