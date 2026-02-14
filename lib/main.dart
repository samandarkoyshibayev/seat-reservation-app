import 'package:flutter/material.dart';
import 'package:seatreservationsystem/config/app_di.dart';
import 'package:seatreservationsystem/features/seat_reservation/presentation/page/seat_reservation_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const SeatReservationPage()
    );
  }
}

