import 'dart:async';
import 'dart:math';
import 'package:hive_ce/hive.dart';
import '../../model/seat_model.dart';

class SeatLocalService {
  final Box<SeatModel> _seatBox;

  List<SeatModel> _seats = [];

  final _controller = StreamController<List<SeatModel>>.broadcast();

  Stream<List<SeatModel>> get seatStream async* {
    yield List<SeatModel>.from(_seats);
    yield* _controller.stream;
  }


  final Map<String, Timer> _lockTimers = {};

  final String _currentUserId = "user_123";
  final String _botId = "bot_999";

  SeatLocalService(this._seatBox) {
    _init();
    _startBackgroundSimulation();
  }

  void _init() {
    if (_seatBox.isEmpty) {
      _seats = List.generate(
          64,
              (index) => SeatModel(
              id: 'seat_$index',
              index: index,
              status: SeatStatusModel.available
          )
      );
    } else {
      // Restore from Hive
      // If a seat was saved as 'Locked' (which shouldn't happen by rule, but just in case), reset it to Available
      final savedSeatsMap = {for (var s in _seatBox.values) s.id: s};

      _seats = List.generate(64, (index) {
        final id = 'seat_$index';
        if (savedSeatsMap.containsKey(id)) {
          return savedSeatsMap[id]!;
        }
        return SeatModel(id: id, index: index, status: SeatStatusModel.available);
      });
    }
    _emit();
  }

  Future<void> toggleSeat(String seatId) async {
    final index = _seats.indexWhere((s) => s.id == seatId);
    if (index == -1) return;

    final seat = _seats[index];

    if (seat.status == SeatStatusModel.available) {
      _lockSeatInternal(index, _currentUserId);
    }
    else if (seat.status == SeatStatusModel.locked && seat.lockedBy == _currentUserId) {
      _unlockSeatInternal(index);
    }
    else if (seat.status == SeatStatusModel.locked && seat.lockedBy != _currentUserId) {
      throw Exception("Seat already locked");
    }
    else if (seat.status == SeatStatusModel.reserved) {
      throw Exception("Seat is already reserved");
    }
  }

  Future<void> confirmReservation() async {
    final myLocks = _seats.where((s) =>
    s.status == SeatStatusModel.locked && s.lockedBy == _currentUserId
    ).toList();

    for (var seat in myLocks) {
      final index = _seats.indexOf(seat);

      final reservedSeat = SeatModel(
        id: seat.id,
        index: seat.index,
        status: SeatStatusModel.reserved,
        lockedBy: null,
        lockExpirationTime: null,
      );

      _seats[index] = reservedSeat;

      _lockTimers[seat.id]?.cancel();
      _lockTimers.remove(seat.id);

      await _seatBox.put(seat.id, reservedSeat);
    }
    _emit();
  }


  void _lockSeatInternal(int index, String userId) {
    final seat = _seats[index];

    if (seat.status != SeatStatusModel.available) return;

    final expiration = DateTime.now().add(const Duration(seconds: 10));

    _seats[index] = SeatModel(
      id: seat.id,
      index: seat.index,
      status: SeatStatusModel.locked,
      lockedBy: userId,
      lockExpirationTime: expiration,
    );
    _lockTimers[seat.id]?.cancel();
    _lockTimers[seat.id] = Timer(const Duration(seconds: 10), () {
      _handleTimeout(seat.id);
    });

    _emit();
  }

  void _unlockSeatInternal(int index) {
    final seat = _seats[index];
    _seats[index] = SeatModel(
        id: seat.id,
        index: seat.index,
        status: SeatStatusModel.available
    );

    _lockTimers[seat.id]?.cancel();
    _lockTimers.remove(seat.id);
    _emit();
  }

  void _handleTimeout(String seatId) {
    final index = _seats.indexWhere((s) => s.id == seatId);
    if (index == -1) return;

    if (_seats[index].status == SeatStatusModel.locked) {
      _unlockSeatInternal(index);
    }
  }

  void _emit() {
    _controller.add(List.from(_seats));
  }

  void _startBackgroundSimulation() {
    Timer.periodic(const Duration(seconds: 3), (timer) {
      final random = Random();
      final randomIndex = random.nextInt(64);
      final seat = _seats[randomIndex];

      if (seat.status == SeatStatusModel.available) {
        _lockSeatInternal(randomIndex, _botId);

        if (random.nextBool()) {
          Future.delayed(const Duration(seconds: 2), () async {
            final currentIndex = _seats.indexWhere((s) => s.id == seat.id);
            final currentSeat = _seats[currentIndex];

            if (currentSeat.status == SeatStatusModel.locked && currentSeat.lockedBy == _botId) {

              final reservedSeat = SeatModel(
                id: currentSeat.id,
                index: currentSeat.index,
                status: SeatStatusModel.reserved,
                lockedBy: null,
                lockExpirationTime: null,
              );

              _seats[currentIndex] = reservedSeat;
              _lockTimers[currentSeat.id]?.cancel();

              await _seatBox.put(currentSeat.id, reservedSeat);
              _emit();
            }
          });
        }
      }
    });
  }

  Future<void> resetAllSeats() async {
    await _seatBox.clear();

    for (var timer in _lockTimers.values) {
      timer.cancel();
    }
    _lockTimers.clear();

    _seats = List.generate(
      64,
          (index) => SeatModel(
        id: 'seat_$index',
        index: index,
        status: SeatStatusModel.available,
      ),
    );

    _emit();
  }
}