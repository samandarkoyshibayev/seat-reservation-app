import '../../../../config/app_resources.dart';
import '../repository/seat_repository.dart';

class ToggleSeatUseCase {
  final SeatRepository _repository;

  ToggleSeatUseCase(this._repository);

  Future<DataState<void>> call(String seatId) {
    return _repository.toggleSeat(seatId);
  }
}