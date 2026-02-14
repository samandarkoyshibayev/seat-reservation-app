import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/app_di.dart';
import '../../domain/entity/seat_entity.dart';
import '../bloc/seat_reservation_page_bloc.dart';
import '../bloc/seat_reservation_page_event.dart';
import '../bloc/seat_reservation_page_state.dart';
import '../widgets/seat_item_widget.dart';

class SeatReservationPage extends StatelessWidget {
  const SeatReservationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SeatReservationPageBloc>()
        ..add(const SeatReservationPageEvent.loadSeats()),
      child: const SeatReservationView(),
    );
  }
}

class SeatReservationView extends StatelessWidget {
  const SeatReservationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      appBar: AppBar(
        title: const Text("Select Seats"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              context.read<SeatReservationPageBloc>().add(
                  const SeatReservationPageEvent.resetAll()
              );
            },
          ),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: BlocListener<SeatReservationPageBloc, SeatReservationPageState>(
        listener: (context, state) {
          if (state is SeatReservationLoaded && state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state.errorMessage!,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 1),
              ),
            );
          }
        },
        child: BlocBuilder<SeatReservationPageBloc, SeatReservationPageState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox(),
              loading: () => const Center(
                child: CircularProgressIndicator(color: Color(0xFFFFA000)),
              ),
              error: (msg) => Center(
                child: Text(msg, style: const TextStyle(color: Colors.white)),
              ),
              loaded: (seats, isConfirming, errorMessage) =>
                  _buildBody(context, seats, isConfirming),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, List<SeatEntity> seats, bool isConfirming) {
    final selectedCount = seats
        .where((s) => s.status == SeatStatus.locked && s.lockedBy == "user_123")
        .length;

    return Column(
      children: [
        const SizedBox(height: 20),
        _buildScreenIndicator(),
        const SizedBox(height: 20),
        _buildLegend(),
        const SizedBox(height: 20),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: seats.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 8,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.0,
              ),
              itemBuilder: (context, index) {
                return SeatItemWidget(
                  seat: seats[index],
                  // Correct context usage
                  onTap: () => context.read<SeatReservationPageBloc>().add(
                    SeatReservationPageEvent.toggleSeat(seats[index].id),
                  ),
                );
              },
            ),
          ),
        ),
        _buildBottomBar(context, selectedCount, isConfirming),
      ],
    );
  }

  Widget _buildScreenIndicator() {
    return Column(
      children: [
        Container(
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 40),
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 1,
              )
            ],
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _legendItem(const Color(0xFF388E3C), "Available"),
        const SizedBox(width: 20),
        _legendItem(const Color(0xFFFFA000), "Selected"),
        const SizedBox(width: 20),
        _legendItem(const Color(0xFFD32F2F), "Reserved"),
      ],
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context, int count, bool isConfirming) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF2C2C2E),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "$count Seat${count != 1 ? 's' : ''} Selected",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Total: \$${count * 12}.00",
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 48,
              width: 140,
              child: ElevatedButton(
                onPressed: (count > 0 && !isConfirming)
                    ? () => context.read<SeatReservationPageBloc>().add(
                  const SeatReservationPageEvent.confirm(),
                )
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFA000),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                  disabledBackgroundColor: Colors.white10,
                ),
                child: isConfirming
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Text(
                  "Buy Ticket",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}