import 'dart:async';
import 'package:flutter/material.dart';
import '../../domain/entity/seat_entity.dart';

class SeatItemWidget extends StatelessWidget {
  final SeatEntity seat;
  final VoidCallback onTap;

  final String currentUserId = "user_123";

  const SeatItemWidget({
    super.key,
    required this.seat,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isReserved = seat.status == SeatStatus.reserved;
    final isLocked = seat.status == SeatStatus.locked;
    final isLockedByMe = isLocked && seat.lockedBy == currentUserId;
    final isAvailable = seat.status == SeatStatus.available;

    Color backgroundColor;
    Color textColor = Colors.white;
    Border? border;

    if (isReserved) {
      backgroundColor = const Color(0xFFD32F2F);
      textColor = Colors.white38;
    } else if (isLockedByMe) {
      backgroundColor = const Color(0xFFFFA000);
      textColor = Colors.black;
      border = Border.all(color: Colors.white, width: 2);
    } else if (isLocked) {
      backgroundColor = const Color(0xFFFFA000);
      textColor = Colors.white38;
    } else {
      backgroundColor = const Color(0xFF388E3C);
    }

    Widget content;
    if (isLockedByMe && seat.lockExpirationTime != null) {
      content = _SeatCountdown(expirationTime: seat.lockExpirationTime!);
    } else if (isReserved) {
      content = const Icon(Icons.close, color: Colors.white38, size: 16);
    } else if (isLocked) {
      content = const Icon(Icons.lock, color: Colors.white38, size: 16);
    } else {
      content = Text(
        "${seat.index + 1}",
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      );
    }
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8),
          border: border,
          boxShadow: isAvailable || isLockedByMe ? [BoxShadow(color: backgroundColor.withOpacity(0.4), blurRadius: 4, offset: const Offset(0, 2))] : null,
        ),
        child: Center(child: content),
      ),
    );

  }
}

class _SeatCountdown extends StatelessWidget {
  final DateTime expirationTime;

  const _SeatCountdown({required this.expirationTime});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Stream.periodic(const Duration(milliseconds: 500), (_) => DateTime.now()),
      builder: (context, snapshot) {
        final now = DateTime.now();
        final remaining = expirationTime.difference(now).inSeconds;

        if (remaining <= 0) {
          return const Icon(Icons.timer_off, size: 14, color: Colors.black);
        }

        return Text(
          "$remaining",
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        );
      },
    );
  }
}