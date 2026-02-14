import '../../../../config/app_resources.dart';
import '../entity/seat_entity.dart';

abstract class SeatRepository {
  Stream<List<SeatEntity>> getSeatsStream();
  Future<DataState<void>> toggleSeat(String seatId);
  Future<DataState<void>> confirmReservation();
  Future<DataState<void>> resetAllSeats();
}