import '../entity/seat_entity.dart';
import '../repository/seat_repository.dart';

class GetSeatsStreamUseCase {
  final SeatRepository _repository;
  GetSeatsStreamUseCase(this._repository);

  Stream<List<SeatEntity>> call() {
    return _repository.getSeatsStream();
  }
}