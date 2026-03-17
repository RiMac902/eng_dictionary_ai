class DatabaseConstants {
  static const String databaseId = '20adf698-ce23-807d-9f2a-eaed0fb4c56c';
  static const String pagesUrl = '/pages';
  static const String databaseQueryUrl = '/databases/$databaseId/query';

  static const String databaseUrl = '/databases/$databaseId';
  static String pageUrl(String pageId) => '/pages/$pageId';
}
