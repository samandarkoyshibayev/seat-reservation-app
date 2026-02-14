import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/seat_entity.dart';

part 'seat_reservation_page_event.freezed.dart';

@freezed
abstract class SeatReservationPageEvent with _$SeatReservationPageEvent {
  const factory SeatReservationPageEvent.loadSeats() = _LoadSeats;
  const factory SeatReservationPageEvent.toggleSeat(String seatId) = _ToggleSeat;
  const factory SeatReservationPageEvent.confirm() = _Confirm;
  const factory SeatReservationPageEvent.updateSeats(List<SeatEntity> seats) = _UpdateSeats;
  const factory SeatReservationPageEvent.resetAll() = _ResetAll;
}