{{#useAppWrite}}import 'package:appwrite/appwrite.dart';{{/useAppWrite}}

class Config {
  static const String connectivityCheckUrl = 'www.google.com';
}

{{#useAppWrite}}
class AppwriteConfig {
  static const String endpoint = 'https://api.{{appName.snakeCase()}}.com/v1';
  static const String projectId = '<projectId>';
}

final Client appwrite = Client(
  endPoint: AppwriteConfig.endpoint,
  // selfSigned: true,
).setProject(AppwriteConfig.projectId);

final Account account = Account(appwrite);
final TablesDB tablesDB = TablesDB(appwrite);
{{/useAppWrite}}