import 'package:eng_dictionary_ai/core/widgets/wondrous_panel.dart';
import 'package:eng_dictionary_ai/presentation/bloc/dictionary/dictionary_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DictionaryBloc, DictionaryState>(
      listenWhen: (previous, current) =>
          previous.error != current.error && current.error != null,
      listener: (context, state) {
        if (state.error != null) {
          showCupertinoDialog(
            context: context,
            builder: (context) => CupertinoAlertDialog(
              title: const Text('Error'),
              content: Text(state.error!),
              actions: [
                CupertinoDialogAction(
                  child: const Text('OK'),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          );
        }
      },
      builder: (context, state) {
        final media = MediaQuery.of(context);
        final double keyboard = media.viewInsets.bottom;
        final double safeBottom = media.viewPadding.bottom;
        const double barBase = 72;
        final bool isBusy = state.isLoading || state.isSaving;
        final double previewBottomPadding =
            120 + (keyboard > 0 ? keyboard : safeBottom + barBase);

        return CupertinoPageScaffold(
          backgroundColor: CupertinoColors.transparent,
          child: Stack(
            children: [
              // Top header panel
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: WondrousPanel(
                    padding: EdgeInsets.zero,
                    radius: 24,
                    backgroundColor: const Color(0xFF111821),
                    child: Container(
                      height: 52,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      alignment: Alignment.center,
                      child: const Text(
                        'English Dictionary',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Positioned.fill(
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      16,
                      76,
                      16,
                      previewBottomPadding,
                    ),
                    child: _ResultPanel(state: state),
                  ),
                ),
              ),

              // Bottom input bar (aligned, avoids zero-width)
              Align(
                alignment: Alignment.bottomCenter,
                child: AnimatedPadding(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  padding: EdgeInsets.only(
                    bottom:
                        16 + (keyboard > 0 ? keyboard : safeBottom + barBase),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      width: double.infinity,
                      child: WondrousPanel(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        radius: 24,
                        backgroundColor: const Color(0xFF111821),
                        child: Row(
                          children: [
                            Expanded(
                              child: CupertinoTextField(
                                controller: _textController,
                                placeholder: 'Enter a word or phrase',
                                enabled: !isBusy,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: CupertinoColors.black.withValues(
                                    alpha: 0.15,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                onSubmitted: (_) => _submit(context),
                              ),
                            ),
                            const SizedBox(width: 8),
                            isBusy
                                ? const CupertinoActivityIndicator()
                                : CupertinoButton(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    child: const Icon(
                                      CupertinoIcons.arrow_up_circle_fill,
                                      size: 28,
                                    ),
                                    onPressed: () => _submit(context),
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _submit(BuildContext context) {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    context.read<DictionaryBloc>().add(DictionaryEvent.addWord(text));
    _textController.clear();
    FocusScope.of(context).unfocus();
  }
}

class _ResultPanel extends StatelessWidget {
  const _ResultPanel({required this.state});

  final DictionaryState state;

  @override
  Widget build(BuildContext context) {
    final hasResult =
        state.word != null ||
        state.meaning.isNotEmpty ||
        state.context.isNotEmpty;

    if (!hasResult) {
      return WondrousPanel(
        radius: 28,
        backgroundColor: const Color(0xFF111821),
        child: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Enter a word to see the translation and example here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: CupertinoColors.systemGrey,
                fontSize: 16,
                height: 1.4,
              ),
            ),
          ),
        ),
      );
    }

    return WondrousPanel(
      radius: 28,
      backgroundColor: const Color(0xFF111821),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      state.word ?? 'Result',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  _StatusBadge(state: state),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Translation',
                style: TextStyle(
                  fontSize: 13,
                  color: CupertinoColors.systemGrey,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                state.meaning.isEmpty
                    ? (state.isLoading
                          ? 'Streaming translation...'
                          : 'No translation yet')
                    : state.meaning,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Context',
                style: TextStyle(
                  fontSize: 13,
                  color: CupertinoColors.systemGrey,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                state.context.isEmpty
                    ? (state.isLoading
                          ? 'Streaming context...'
                          : 'No context yet')
                    : state.context,
                style: const TextStyle(
                  fontSize: 17,
                  height: 1.5,
                  color: Color(0xFFD7DEE8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.state});

  final DictionaryState state;

  @override
  Widget build(BuildContext context) {
    final bool isActive = state.isLoading || state.isSaving;
    final Color backgroundColor;
    final Color textColor;
    final String label;

    if (state.isLoading) {
      backgroundColor = const Color(0x1A4CD964);
      textColor = const Color(0xFF7DFFB0);
      label = 'Streaming';
    } else if (state.isSaving) {
      backgroundColor = const Color(0x1A5AC8FA);
      textColor = const Color(0xFF8CD8FF);
      label = 'Saving';
    } else if (state.isSuccess) {
      backgroundColor = const Color(0x1A32D74B);
      textColor = const Color(0xFF86F59C);
      label = 'Saved';
    } else {
      backgroundColor = const Color(0x14FFFFFF);
      textColor = CupertinoColors.systemGrey;
      label = 'Preview';
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: isActive
              ? textColor.withValues(alpha: 0.35)
              : const Color(0x1FFFFFFF),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
