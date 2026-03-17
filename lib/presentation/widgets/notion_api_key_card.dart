import 'package:eng_dictionary_ai/core/services/notion_api_key_storage.dart';
import 'package:eng_dictionary_ai/core/widgets/wondrous_panel.dart';
import 'package:eng_dictionary_ai/injection.dart';
import 'package:flutter/cupertino.dart';

class NotionApiKeyCard extends StatefulWidget {
  const NotionApiKeyCard({super.key});

  @override
  State<NotionApiKeyCard> createState() => _NotionApiKeyCardState();
}

class _NotionApiKeyCardState extends State<NotionApiKeyCard> {
  final NotionApiKeyStorage _storage = getIt<NotionApiKeyStorage>();
  final TextEditingController _controller = TextEditingController();
  bool _hasToken = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    final has = await _storage.hasToken();
    if (mounted) setState(() => _hasToken = has);
    setState(() => _loading = false);
  }

  Future<void> _save() async {
    final value = _controller.text.trim();
    await _storage.setToken(value.isEmpty ? null : value);
    if (mounted) setState(() => _hasToken = value.isNotEmpty);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const WondrousPanel(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        radius: 22,
        backgroundColor: Color(0xFF111821),
        child: Center(child: CupertinoActivityIndicator()),
      );
    }
    return WondrousPanel(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      radius: 22,
      backgroundColor: const Color(0xFF111821),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(CupertinoIcons.lock_fill, color: CupertinoColors.activeBlue),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Notion API key',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (_hasToken)
                const Text(
                  'Saved',
                  style: TextStyle(color: CupertinoColors.activeGreen),
                ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Paste your Notion integration token to sync and view your Notion database.',
            style: TextStyle(fontSize: 13, color: CupertinoColors.inactiveGray),
          ),
          const SizedBox(height: 12),
          CupertinoTextField(
            controller: _controller,
            placeholder: 'ntn_... or secret_...',
            obscureText: true,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: CupertinoColors.black.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                onPressed: _save,
                child: const Text('Save'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
