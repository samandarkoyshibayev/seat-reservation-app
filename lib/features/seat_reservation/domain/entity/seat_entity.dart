enum SeatStatus { available, locked, reserved }

class SeatEntity {
  final String id;
  final int index;
  final SeatStatus status;
  final String? lockedBy;
  final DateTime? lockExpirationTime;

  const SeatEntity({
    required this.id,
    required this.index,
    required this.status,
    this.lockedBy,
    this.lockExpirationTime,
  });

  // Helper for UI
  bool isLockedByMe(String userId) => status == SeatStatus.locked && lockedBy == userId;
}