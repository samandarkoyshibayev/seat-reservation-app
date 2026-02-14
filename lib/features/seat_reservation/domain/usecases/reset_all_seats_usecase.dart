import '../../../../config/app_resources.dart';
import '../repository/seat_repository.dart';

class ResetAllSeatsUseCase {
  final SeatRepository _repository;
  ResetAllSeatsUseCase(this._repository);

  Future<DataState<void>> call() {
    return _repository.resetAllSeats();
  }
}