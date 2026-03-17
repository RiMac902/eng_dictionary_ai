import 'package:eng_dictionary_ai/core/constants/status_constants.dart';
import 'package:eng_dictionary_ai/core/widgets/wondrous_panel.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/repositories/vocabulary_repository.dart';
import 'package:eng_dictionary_ai/injection.dart';
import 'package:eng_dictionary_ai/presentation/widgets/notion_api_key_card.dart';
import 'package:flutter/cupertino.dart';

class WordsDatabasePage extends StatefulWidget {
  const WordsDatabasePage({super.key});

  @override
  State<WordsDatabasePage> createState() => _WordsDatabasePageState();
}

class _WordsDatabasePageState extends State<WordsDatabasePage> {
  final VocabularyRepository _vocabulary = getIt<VocabularyRepository>();
  Future<List<InsertPagesEntity>>? _future;
  String _query = '';
  DateTime? _lastRefresh;
  bool _syncing = false;
  bool _syncSuccess = false;
  String? _syncError;
  int _unsyncedCount = 0;
  bool _importing = false;
  String? _importError;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final wordsFuture = _vocabulary.getWords();
    setState(() {
      _future = wordsFuture;
      _lastRefresh = DateTime.now();
    });
    final list = await wordsFuture;
    if (mounted) {
      setState(() => _unsyncedCount =
          list.where((e) => e.id.startsWith('local_')).length);
    }
  }

  Future<void> _refresh() async {
    final wordsFuture = _vocabulary.getWords();
    setState(() => _future = wordsFuture);
    final list = await wordsFuture;
    if (mounted) {
      setState(() {
        _lastRefresh = DateTime.now();
        _unsyncedCount = list.where((e) => e.id.startsWith('local_')).length;
      });
    }
  }

  Future<void> _syncToNotion() async {
    setState(() {
      _syncing = true;
      _syncError = null;
      _syncSuccess = false;
    });
    final result = await _vocabulary.syncToNotion();
    if (!mounted) return;
    result.fold(
      (failure) => setState(() {
        _syncing = false;
        _syncError = failure.error;
        _syncSuccess = false;
      }),
      (_) => setState(() {
        _syncing = false;
        _syncError = null;
        _syncSuccess = true;
        _unsyncedCount = 0;
      }),
    );
    _refresh();
  }

  Future<void> _importFromNotion() async {
    setState(() {
      _importing = true;
      _importError = null;
    });
    final result = await _vocabulary.importFromNotion();
    if (!mounted) return;
    result.fold(
      (failure) => setState(() {
        _importing = false;
        _importError = failure.error;
      }),
      (_) => setState(() {
        _importing = false;
        _importError = null;
      }),
    );
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom;
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.transparent,
      child: FutureBuilder<List<InsertPagesEntity>>(
        future: _future,
        builder: (context, snapshot) {
          final items = snapshot.data ?? [];
          final wordCount = items.length;
          final slivers = <Widget>[
            CupertinoSliverNavigationBar(
              largeTitle: const Text('Dictionary'),
              trailing: CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: _syncing ? null : _refresh,
                child: _syncing
                    ? const CupertinoActivityIndicator()
                    : const Icon(CupertinoIcons.refresh),
              ),
            ),
            CupertinoSliverRefreshControl(onRefresh: _refresh),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: NotionApiKeyCard(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: WondrousPanel(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  radius: 22,
                  backgroundColor: const Color(0xFF111821),
                  child: CupertinoSearchTextField(
                    placeholder: 'Search words',
                    backgroundColor: CupertinoColors.black.withOpacity(0.12),
                    onChanged: (value) => setState(() => _query = value.trim()),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: _StatsCard(
                  lastRefresh: _lastRefresh,
                  wordCount: wordCount,
                  unsyncedCount: _unsyncedCount,
                  syncing: _syncing,
                  syncSuccess: _syncSuccess,
                  syncError: _syncError,
                  onSync: _syncToNotion,
                  importing: _importing,
                  importError: _importError,
                  onImportFromNotion: _importFromNotion,
                ),
              ),
            ),
          ];

          if (snapshot.connectionState == ConnectionState.waiting &&
              snapshot.data == null) {
            slivers.add(
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(child: CupertinoActivityIndicator()),
              ),
            );
          } else if (snapshot.hasError) {
            slivers.add(
              const _ErrorSliver(
                message: 'Something went wrong. Pull to refresh.',
              ),
            );
          } else {
            final filtered = _applyFilter(items);
            if (filtered.isEmpty) {
              slivers.add(const _EmptySliver());
            } else {
              slivers.add(
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: _WordCard(item: filtered[index]),
                    ),
                    childCount: filtered.length,
                  ),
                ),
              );
            }
          }

          slivers.add(
            SliverToBoxAdapter(
              child: SizedBox(height: bottomPadding + 120),
            ),
          );

          return CustomScrollView(slivers: slivers);
        },
      ),
    );
  }

  List<InsertPagesEntity> _applyFilter(List<InsertPagesEntity> items) {
    if (_query.isEmpty) return items;
    final needle = _query.toLowerCase();
    return items.where((item) {
      return item.word.toLowerCase().contains(needle) ||
          item.meaning.toLowerCase().contains(needle) ||
          item.context.toLowerCase().contains(needle);
    }).toList();
  }
}

class _StatsCard extends StatelessWidget {
  const _StatsCard({
    this.lastRefresh,
    required this.wordCount,
    required this.unsyncedCount,
    required this.syncing,
    required this.syncSuccess,
    this.syncError,
    required this.onSync,
    required this.importing,
    this.importError,
    required this.onImportFromNotion,
  });

  final DateTime? lastRefresh;
  final int wordCount;
  final int unsyncedCount;
  final bool syncing;
  final bool syncSuccess;
  final String? syncError;
  final VoidCallback onSync;
  final bool importing;
  final String? importError;
  final VoidCallback onImportFromNotion;

  @override
  Widget build(BuildContext context) {
    final refreshLabel =
        lastRefresh == null ? '—' : _formatDate(lastRefresh!);
    final isOffline = syncError != null && syncError!.isNotEmpty;
    return WondrousPanel(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      radius: 26,
      backgroundColor: const Color(0xFF111821),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                CupertinoIcons.cloud,
                color: isOffline
                    ? CupertinoColors.systemOrange
                    : CupertinoColors.activeGreen,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isOffline ? 'Offline' : 'Local vocabulary',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Words: $wordCount · Refreshed: $refreshLabel',
                      style: TextStyle(
                        fontSize: 12,
                        color: CupertinoTheme.of(context)
                            .textTheme
                            .textStyle
                            .color
                            ?.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                minSize: 0,
                onPressed: importing ? null : onImportFromNotion,
                child: Text(
                  importing ? 'Loading…' : 'Load from Notion',
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              if (importError != null && importError!.isNotEmpty)
                Expanded(
                  child: Text(
                    importError!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: CupertinoColors.systemRed,
                    ),
                  ),
                ),
            ],
          ),
          if (unsyncedCount > 0 || syncSuccess || isOffline) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                if (unsyncedCount > 0)
                  Text(
                    '$unsyncedCount not synced to Notion',
                    style: TextStyle(
                      fontSize: 12,
                      color: CupertinoTheme.of(context)
                          .textTheme
                          .textStyle
                          .color
                          ?.withOpacity(0.7),
                    ),
                  ),
                const Spacer(),
                if (syncSuccess)
                  const Text(
                    'Synced',
                    style: TextStyle(
                      fontSize: 12,
                      color: CupertinoColors.activeGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                else if (isOffline)
                  CupertinoButton(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    minSize: 0,
                    onPressed: syncing ? null : onSync,
                    child: Text(
                      syncing ? 'Syncing…' : 'Reconnect',
                      style: const TextStyle(fontSize: 13),
                    ),
                  )
                else if (unsyncedCount > 0)
                  CupertinoButton(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    minSize: 0,
                    onPressed: syncing ? null : onSync,
                    child: Text(
                      syncing ? 'Syncing…' : 'Sync to Notion',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String _formatDate(DateTime value) {
    final local = value.toLocal();
    final yyyy = local.year.toString().padLeft(4, '0');
    final mm = local.month.toString().padLeft(2, '0');
    final dd = local.day.toString().padLeft(2, '0');
    final hh = local.hour.toString().padLeft(2, '0');
    final min = local.minute.toString().padLeft(2, '0');
    return '$yyyy-$mm-$dd $hh:$min';
  }
}

class _WordCard extends StatelessWidget {
  const _WordCard({required this.item});

  final InsertPagesEntity item;

  @override
  Widget build(BuildContext context) {
    return WondrousPanel(
      padding: const EdgeInsets.all(16),
      radius: 26,
      backgroundColor: const Color(0xFF111821),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.word,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              _StatusPill(status: item.status),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            item.meaning,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              color: CupertinoTheme.of(context)
                  .textTheme
                  .textStyle
                  .color
                  ?.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.context,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 13,
              color: CupertinoTheme.of(context)
                  .textTheme
                  .textStyle
                  .color
                  ?.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Updated ${_formatDate(item.lastEditedAt)}',
            style: TextStyle(
              fontSize: 11,
              color: CupertinoTheme.of(context)
                  .textTheme
                  .textStyle
                  .color
                  ?.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime value) {
    final local = value.toLocal();
    final yyyy = local.year.toString().padLeft(4, '0');
    final mm = local.month.toString().padLeft(2, '0');
    final dd = local.day.toString().padLeft(2, '0');
    return '$yyyy-$mm-$dd';
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final NotionStatus status;

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withOpacity(0.6)),
      ),
      child: Text(
        status.value,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Color _statusColor(NotionStatus status) {
    switch (status) {
      case NotionStatus.done:
        return CupertinoColors.systemGreen;
      case NotionStatus.inProgress:
        return CupertinoColors.systemOrange;
      case NotionStatus.todo:
        return CupertinoColors.systemGrey;
    }
  }
}

class _ErrorSliver extends StatelessWidget {
  const _ErrorSliver({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: CupertinoTheme.of(context)
                .textTheme
                .textStyle
                .color
                ?.withOpacity(0.7),
          ),
        ),
      ),
    );
  }
}

class _EmptySliver extends StatelessWidget {
  const _EmptySliver();

  @override
  Widget build(BuildContext context) {
    return const SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text('No words yet. Pull to refresh.'),
      ),
    );
  }
}
