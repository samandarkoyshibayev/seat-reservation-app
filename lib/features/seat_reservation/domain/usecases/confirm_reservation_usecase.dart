import '../../../../config/app_resources.dart';
import '../repository/seat_repository.dart';

class ConfirmReservationUseCase {
  final SeatRepository _repository;

  ConfirmReservationUseCase(this._repository);

  Future<DataState<void>> call() {
    return _repository.confirmReservation();
  }
}