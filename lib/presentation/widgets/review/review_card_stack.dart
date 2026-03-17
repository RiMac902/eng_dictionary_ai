import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/core/widgets/wondrous_panel.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:flutter/cupertino.dart';

class ReviewCardStack extends StatefulWidget {
  const ReviewCardStack({
    super.key,
    required this.card,
    required this.nextCard,
    required this.onRateCard,
    this.resetKey,
  });

  final ReviewCardEntity card;
  final ReviewCardEntity? nextCard;
  final void Function(ReviewCardEntity card, ReviewRating rating) onRateCard;
  final int? resetKey;

  @override
  State<ReviewCardStack> createState() => _ReviewCardStackState();
}

class _ReviewCardStackState extends State<ReviewCardStack>
    with SingleTickerProviderStateMixin {
  bool _showAnswer = false;
  Offset _dragOffset = Offset.zero;
  bool _isAnimating = false;
  Size? _cardSize;
  late final AnimationController _swipeController;
  Animation<Offset>? _swipeAnimation;
  ReviewCardEntity? _queuedCard;
  ReviewRating? _queuedRating;

  @override
  void initState() {
    super.initState();
    _swipeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
    )
      ..addListener(() {
        if (!_isAnimating) return;
        final animation = _swipeAnimation;
        if (animation != null) {
          setState(() => _dragOffset = animation.value);
        }
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          final card = _queuedCard;
          final rating = _queuedRating;
          _queuedCard = null;
          _queuedRating = null;
          setState(() => _isAnimating = false);
          if (card != null && rating != null) {
            _dragOffset = Offset.zero;
            _showAnswer = false;
            _swipeController.reset();
            widget.onRateCard(card, rating);
          }
        }
      });
  }

  @override
  void didUpdateWidget(ReviewCardStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.resetKey != null && widget.resetKey != oldWidget.resetKey) {
      setState(() {
        _dragOffset = Offset.zero;
        _showAnswer = false;
        _isAnimating = false;
        _queuedCard = null;
        _queuedRating = null;
      });
      _swipeController.reset();
    }
  }

  @override
  void dispose() {
    _swipeController.dispose();
    super.dispose();
  }

  void _triggerRating(ReviewCardEntity card, ReviewRating rating) {
    if (_isAnimating) return;
    final size = _cardSize ?? MediaQuery.sizeOf(context);
    _queuedCard = card;
    _queuedRating = rating;
    _isAnimating = true;
    _animateOut(rating, size);
  }

  void _animateBack() {
    _swipeAnimation = Tween<Offset>(
      begin: _dragOffset,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _swipeController,
        curve: Curves.easeOutBack,
      ),
    );
    _swipeController.forward(from: 0);
  }

  void _animateOut(ReviewRating rating, Size size) {
    Offset target;
    switch (rating) {
      case ReviewRating.again:
        target = Offset(-size.width * 1.2, _dragOffset.dy);
        break;
      case ReviewRating.good:
        target = Offset(size.width * 1.2, _dragOffset.dy);
        break;
      case ReviewRating.easy:
        target = Offset(_dragOffset.dx, -size.height * 1.1);
        break;
      case ReviewRating.hard:
        target = Offset(_dragOffset.dx, size.height * 1.1);
        break;
    }
    _swipeAnimation = Tween<Offset>(
      begin: _dragOffset,
      end: target,
    ).animate(
      CurvedAnimation(
        parent: _swipeController,
        curve: Curves.easeIn,
      ),
    );
    _swipeController.forward(from: 0);
  }

  ReviewRating? _ratingForSwipe(Offset offset, Velocity velocity, Size size) {
    final vx = velocity.pixelsPerSecond.dx;
    final vy = velocity.pixelsPerSecond.dy;
    final horizontalLimit = size.width * 0.22;
    final verticalLimit = size.height * 0.12;
    final horizontal = offset.dx.abs() > horizontalLimit || vx.abs() > 900;
    final vertical = offset.dy.abs() > verticalLimit || vy.abs() > 900;
    if (horizontal) {
      return offset.dx >= 0 ? ReviewRating.good : ReviewRating.again;
    }
    if (vertical) {
      return offset.dy <= 0 ? ReviewRating.easy : ReviewRating.hard;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final card = widget.card;
    final nextCard = widget.nextCard;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Column(
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final size = constraints.biggest;
                _cardSize = size;
                final progress =
                    (_dragOffset.distance / (size.width * 0.45)).clamp(0.0, 1.0);
                final rotation = (_dragOffset.dx / size.width) * 0.22;

                return Stack(
                  children: [
                    if (nextCard != null)
                      Positioned.fill(
                        child: Transform.scale(
                          scale: 0.96 + (progress * 0.04),
                          child: Opacity(
                            opacity: 0.85 + (progress * 0.15),
                            child: _ReviewCardSurface(
                              card: nextCard,
                              showAnswer: false,
                            ),
                          ),
                        ),
                      ),
                    Positioned.fill(
                      child: GestureDetector(
                        onTap: () =>
                            setState(() => _showAnswer = !_showAnswer),
                        onPanStart: (_) {
                          if (_isAnimating) return;
                          if (!_showAnswer) setState(() => _showAnswer = true);
                        },
                        onPanUpdate: (d) {
                          if (_isAnimating) return;
                          setState(() => _dragOffset += d.delta);
                        },
                        onPanEnd: (details) {
                          if (_isAnimating) return;
                          final rating = _ratingForSwipe(
                              _dragOffset, details.velocity, size);
                          if (rating == null) {
                            _animateBack();
                          } else {
                            _queuedCard = card;
                            _queuedRating = rating;
                            _isAnimating = true;
                            _animateOut(rating, size);
                          }
                        },
                        child: Transform.translate(
                          offset: _dragOffset,
                          child: Transform.rotate(
                            angle: rotation,
                            child: _ReviewCardSurface(
                              card: card,
                              showAnswer: _showAnswer,
                              likeOpacity: (_dragOffset.dx / (size.width * 0.18))
                                  .clamp(0.0, 1.0),
                              nopeOpacity:
                                  (-_dragOffset.dx / (size.width * 0.18))
                                      .clamp(0.0, 1.0),
                              easyOpacity:
                                  (-_dragOffset.dy / (size.height * 0.12))
                                      .clamp(0.0, 1.0),
                              hardOpacity:
                                  (_dragOffset.dy / (size.height * 0.12))
                                      .clamp(0.0, 1.0),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          if (!_showAnswer)
            CupertinoButton.filled(
              onPressed: () => setState(() => _showAnswer = true),
              child: const Text('Show Answer'),
            ),
          if (_showAnswer)
            Row(
              children: [
                Expanded(
                  child: _ReviewRatingButton(
                    label: 'Again',
                    color: CupertinoColors.systemRed,
                    onTap: () => _triggerRating(card, ReviewRating.again),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ReviewRatingButton(
                    label: 'Hard',
                    color: CupertinoColors.systemOrange,
                    onTap: () => _triggerRating(card, ReviewRating.hard),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ReviewRatingButton(
                    label: 'Good',
                    color: CupertinoColors.systemGreen,
                    onTap: () => _triggerRating(card, ReviewRating.good),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ReviewRatingButton(
                    label: 'Easy',
                    color: CupertinoColors.systemBlue,
                    onTap: () => _triggerRating(card, ReviewRating.easy),
                  ),
                ),
              ],
            ),
          const SizedBox(height: 12),
          Text(
            'Tap to flip · Swipe right/left (good/again), up/down (easy/hard)',
            style: TextStyle(
              fontSize: 12,
              color: CupertinoTheme.of(context)
                  .textTheme
                  .textStyle
                  .color
                  ?.withOpacity(0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReviewQuestionSide extends StatelessWidget {
  const _ReviewQuestionSide({required this.card});

  final ReviewCardEntity card;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('question'),
      padding: const EdgeInsets.all(24),
      alignment: Alignment.center,
      child: Text(
        card.word,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
      ),
    );
  }
}

class _ReviewAnswerSide extends StatelessWidget {
  const _ReviewAnswerSide({required this.card});

  final ReviewCardEntity card;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('answer'),
      padding: const EdgeInsets.all(24),
      alignment: Alignment.topLeft,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              card.word,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              card.meaning,
              style: TextStyle(
                fontSize: 16,
                color: CupertinoTheme.of(context)
                    .textTheme
                    .textStyle
                    .color
                    ?.withOpacity(0.85),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              card.context,
              style: TextStyle(
                fontSize: 14,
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
    );
  }
}

class _ReviewCardSurface extends StatelessWidget {
  const _ReviewCardSurface({
    required this.card,
    required this.showAnswer,
    this.likeOpacity = 0,
    this.nopeOpacity = 0,
    this.easyOpacity = 0,
    this.hardOpacity = 0,
  });

  final ReviewCardEntity card;
  final bool showAnswer;
  final double likeOpacity;
  final double nopeOpacity;
  final double easyOpacity;
  final double hardOpacity;

  @override
  Widget build(BuildContext context) {
    const radius = 28.0;
    return WondrousPanel(
      padding: EdgeInsets.zero,
      radius: radius,
      backgroundColor: const Color(0xFF111821),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              child: showAnswer
                  ? _ReviewAnswerSide(card: card)
                  : _ReviewQuestionSide(card: card),
            ),
            _ReviewSwipeStamp(
              label: 'KNOWN',
              color: CupertinoColors.systemGreen,
              alignment: Alignment.topLeft,
              opacity: likeOpacity,
              rotation: -0.12,
            ),
            _ReviewSwipeStamp(
              label: 'AGAIN',
              color: CupertinoColors.systemRed,
              alignment: Alignment.topRight,
              opacity: nopeOpacity,
              rotation: 0.12,
            ),
            _ReviewSwipeStamp(
              label: 'EASY',
              color: CupertinoColors.systemBlue,
              alignment: Alignment.topCenter,
              opacity: easyOpacity,
              rotation: 0,
            ),
            _ReviewSwipeStamp(
              label: 'HARD',
              color: CupertinoColors.systemOrange,
              alignment: Alignment.bottomCenter,
              opacity: hardOpacity,
              rotation: 0,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewSwipeStamp extends StatelessWidget {
  const _ReviewSwipeStamp({
    required this.label,
    required this.color,
    required this.alignment,
    required this.opacity,
    required this.rotation,
  });

  final String label;
  final Color color;
  final Alignment alignment;
  final double opacity;
  final double rotation;

  @override
  Widget build(BuildContext context) {
    if (opacity <= 0) return const SizedBox.shrink();
    return Align(
      alignment: alignment,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Opacity(
          opacity: opacity,
          child: Transform.rotate(
            angle: rotation,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: color, width: 2),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReviewRatingButton extends StatelessWidget {
  const _ReviewRatingButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.symmetric(vertical: 10),
      color: color.withOpacity(0.18),
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}
