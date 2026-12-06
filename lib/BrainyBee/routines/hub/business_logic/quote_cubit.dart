import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/quote_model.dart';

enum QuoteStatus { loading, ready, failure }

class QuoteState {
  const QuoteState({this.status = QuoteStatus.loading, this.quote});

  final QuoteStatus status;
  final Quote? quote;
}

class QuoteCubit extends Cubit<QuoteState> {
  QuoteCubit(this._repository) : super(const QuoteState());

  final QuoteRepository _repository;

  Future<void> load() async {
    emit(const QuoteState());
    try {
      final quote = await _repository.getTodayQuote();
      if (isClosed) return;
      emit(QuoteState(status: QuoteStatus.ready, quote: quote));
    } catch (_) {
      if (isClosed) return;
      emit(const QuoteState(status: QuoteStatus.failure));
    }
  }
}