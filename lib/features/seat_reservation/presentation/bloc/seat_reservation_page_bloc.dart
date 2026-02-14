import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:seatreservationsystem/features/seat_reservation/presentation/bloc/seat_reservation_page_event.dart';
import 'package:seatreservationsystem/features/seat_reservation/presentation/bloc/seat_reservation_page_state.dart';
import '../../../../config/app_resources.dart';
import '../../domain/entity/seat_entity.dart';
import '../../domain/usecases/get_seats_stream_usecase.dart';
import '../../domain/usecases/reset_all_seats_usecase.dart';
import '../../domain/usecases/toggle_seat_usecase.dart';
import '../../domain/usecases/confirm_reservation_usecase.dart';

class SeatReservationPageBloc extends Bloc<SeatReservationPageEvent, SeatReservationPageState> {
  final GetSeatsStreamUseCase _getSeatsUseCase;
  final ToggleSeatUseCase _toggleSeatUseCase;
  final ConfirmReservationUseCase _confirmReservationUseCase;
  final ResetAllSeatsUseCase _resetAllSeatsUseCase;

  StreamSubscription<List<SeatEntity>>? _seatsSubscription;

  SeatReservationPageBloc(
      this._getSeatsUseCase,
      this._toggleSeatUseCase,
      this._confirmReservationUseCase,
      this._resetAllSeatsUseCase,
      ) : super(const SeatReservationPageState.initial()) {

    on<SeatReservationPageEvent>((event, emit) async {
      await event.when(
        loadSeats: () => _onLoadSeats(emit),
        toggleSeat: (id) => _onToggleSeat(id, emit),
        confirm: () => _onConfirm(emit),
        updateSeats: (seats) => _onUpdateSeats(seats, emit),
        resetAll: () => _onResetAll(emit),
      );
    });
  }

  Future<void> _onLoadSeats(Emitter<SeatReservationPageState> emit) async {
    emit(const SeatReservationPageState.loading());

    await _seatsSubscription?.cancel();
    _seatsSubscription = _getSeatsUseCase().listen(
          (seats) {
        add(SeatReservationPageEvent.updateSeats(seats));
      },
      onError: (error) {
      },
    );
  }
  Future<void> _onUpdateSeats(List<SeatEntity> seats, Emitter<SeatReservationPageState> emit) async {
    emit(SeatReservationPageState.loaded(seats: seats));
  }

  Future<void> _onToggleSeat(String id, Emitter<SeatReservationPageState> emit) async {
    final result = await _toggleSeatUseCase(id);

    if (result is DataFailed) {
      if (state is SeatReservationLoaded) {
        final currentState = state as SeatReservationLoaded;
        emit(currentState.copyWith(errorMessage: result.error ?? "Seat already locked"));
        emit(currentState.copyWith(errorMessage: null));
      }
    }
  }

  Future<void> _onConfirm(Emitter<SeatReservationPageState> emit) async {
    if (state is SeatReservationLoaded) {

      emit((state as SeatReservationLoaded).copyWith(isConfirming: true));

      await _confirmReservationUseCase();
    }
  }
  Future<void> _onResetAll(Emitter<SeatReservationPageState> emit) async {
    await _resetAllSeatsUseCase();
  }

  @override
  Future<void> close() {
    _seatsSubscription?.cancel();
    return super.close();
  }
}
