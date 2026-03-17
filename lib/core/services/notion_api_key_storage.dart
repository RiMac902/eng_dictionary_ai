import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

abstract interface class NotionApiKeyStorage {
  Future<String?> getToken();
  Future<void> setToken(String? value);
  Future<bool> hasToken();
}

const String _keyNotionToken = 'notion_integration_token';

@LazySingleton(as: NotionApiKeyStorage)
class NotionApiKeyStorageImpl implements NotionApiKeyStorage {
  NotionApiKeyStorageImpl(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<String?> getToken() => _storage.read(key: _keyNotionToken);

  @override
  Future<void> setToken(String? value) {
    if (value == null || value.isEmpty) {
      return _storage.delete(key: _keyNotionToken);
    }
    return _storage.write(key: _keyNotionToken, value: value);
  }

  @override
  Future<bool> hasToken() async {
    final t = await getToken();
    return t != null && t.isNotEmpty;
  }
}
