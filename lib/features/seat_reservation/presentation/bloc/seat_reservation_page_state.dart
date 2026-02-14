import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/seat_entity.dart';
part 'seat_reservation_page_state.freezed.dart';

@freezed
abstract class SeatReservationPageState with _$SeatReservationPageState {
  const factory SeatReservationPageState.initial() = _Initial;
  const factory SeatReservationPageState.loading() = _Loading;
  const factory SeatReservationPageState.loaded({
    required List<SeatEntity> seats,
    @Default(false) bool isConfirming,
    String? errorMessage,
  }) = SeatReservationLoaded;
  const factory SeatReservationPageState.error(String message) = _Error;
}