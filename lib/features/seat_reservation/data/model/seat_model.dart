
import 'package:hive_ce/hive.dart';
import '../../domain/entity/seat_entity.dart';
part 'seat_model.g.dart';


@HiveType(typeId: 0)
enum SeatStatusModel {
  @HiveField(0) available,
  @HiveField(1) locked,
  @HiveField(2) reserved
}

@HiveType(typeId: 1)
class SeatModel extends HiveObject {
  @HiveField(0) final String id;
  @HiveField(1) final int index;
  @HiveField(2) final SeatStatusModel status;
  @HiveField(3) final String? lockedBy;
  @HiveField(4) final DateTime? lockExpirationTime;

  SeatModel({
    required this.id,
    required this.index,
    required this.status,
    this.lockedBy,
    this.lockExpirationTime
  });

  SeatEntity toEntity() {
    return SeatEntity(
      id: id,
      index: index,
      status: SeatStatus.values[status.index],
      lockedBy: lockedBy,
      lockExpirationTime: lockExpirationTime,
    );
  }

  static SeatModel fromEntity(SeatEntity entity) {
    return SeatModel(
        id: entity.id,
        index: entity.index,
        status: SeatStatusModel.values[entity.status.index],
        lockedBy: entity.lockedBy,
        lockExpirationTime: entity.lockExpirationTime
    );
  }
}