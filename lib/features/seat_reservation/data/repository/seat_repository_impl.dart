import 'dart:async';
import '../../../../config/app_resources.dart';
import '../../domain/entity/seat_entity.dart';
import '../../domain/repository/seat_repository.dart';
import '../data_sources/local/seat_local_service.dart';

class SeatRepositoryImpl implements SeatRepository {
  final SeatLocalService _service;

  SeatRepositoryImpl(this._service);

  @override
  Stream<List<SeatEntity>> getSeatsStream() {
    return _service.seatStream.map(
            (models) => models.map((m) => m.toEntity()).toList()
    );
  }

  @override
  Future<DataState<void>> toggleSeat(String seatId) async {
    try {
      await _service.toggleSeat(seatId);
      return const DataSuccess(null);
    } catch (e) {
      return DataFailed(e.toString().replaceAll("Exception: ", ""));
    }
  }

  @override
  Future<DataState<void>> confirmReservation() async {
    try {
      await _service.confirmReservation();
      return const DataSuccess(null);
    } catch (e) {
      return DataFailed(e.toString());
    }
  }

  @override
  Future<DataState<void>> resetAllSeats() async {
    try {
      await _service.resetAllSeats();
      return const DataSuccess(null);
    } catch (e) {
      return DataFailed(e.toString());
    }
  }
}