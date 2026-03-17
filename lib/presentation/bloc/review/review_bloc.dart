import 'package:bloc/bloc.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/usecases/review_usecases/get_review_queue_usecase.dart';
import 'package:eng_dictionary_ai/domain/usecases/review_usecases/rate_card_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'review_event.dart';
part 'review_state.dart';
part 'review_bloc.freezed.dart';

@injectable
class ReviewBloc extends Bloc<ReviewEvent, ReviewState> {
  ReviewBloc(this._getReviewQueue, this._rateCard)
      : super(const ReviewState()) {
    on<ReviewEvent>((event, emit) async {
      switch (event) {
        case LoadReview():
          await _onLoadReview(emit);
        case RateCard():
          _onRateCard(event, emit);
        case ClearError():
          emit(state.copyWith(error: null));
      }
    });
  }

  final GetReviewQueueUseCase _getReviewQueue;
  final RateCardUseCase _rateCard;

  Future<void> _onLoadReview(Emitter<ReviewState> emit) async {
    emit(state.copyWith(loading: true, error: null));
    try {
      final queue = await _getReviewQueue();
      emit(state.copyWith(loading: false, queue: queue));
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }

  void _onRateCard(RateCard event, Emitter<ReviewState> emit) {
    if (state.queue.isEmpty) return;
    final idx = state.queue.indexWhere((c) => c.id == event.card.id);
    if (idx < 0) return;

    final nextQueue = List<ReviewCardEntity>.from(state.queue)..removeAt(idx);
    emit(state.copyWith(queue: nextQueue));

    final card = event.card;
    final rating = event.rating;
    _rateCard(card, rating).then((result) {
      if (isClosed) return;
      result.fold(
        (failure) => emit(state.copyWith(error: failure.message)),
        (_) {},
      );
    });
  }
}
