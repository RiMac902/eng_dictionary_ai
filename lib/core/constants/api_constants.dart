import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static const String notionBaseUrl = 'https://api.notion.com/v1';
  static const String notionVersion = '2022-06-28';
  static const String notionAuthUrl =
      'https://api.notion.com/v1/oauth/authorize';
  static final String notionClientSecret =
      dotenv.env['NOTION_CLIENT_SECRET'] ?? '_NO_API_KEY_';
  static final String openAiApiKey =
      dotenv.env['OPENAI_API_KEY'] ?? '_NO_API_KEY_';
  static const String openAiBaseUrl = 'https://api.openai.com/v1';
  static final String openAiModel = dotenv.env['OPENAI_MODEL'] ?? 'gpt-4o-mini';
}
