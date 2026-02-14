import 'package:get_it/get_it.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:seatreservationsystem/features/seat_reservation/domain/usecases/reset_all_seats_usecase.dart';
import 'package:seatreservationsystem/features/seat_reservation/presentation/bloc/seat_reservation_page_bloc.dart';

import '../features/seat_reservation/data/data_sources/local/seat_local_service.dart';
import '../features/seat_reservation/data/model/seat_model.dart';
import '../features/seat_reservation/data/repository/seat_repository_impl.dart';
import '../features/seat_reservation/domain/repository/seat_repository.dart';
import '../features/seat_reservation/domain/usecases/confirm_reservation_usecase.dart';
import '../features/seat_reservation/domain/usecases/get_seats_stream_usecase.dart';
import '../features/seat_reservation/domain/usecases/toggle_seat_usecase.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  await Hive.initFlutter();
  Hive.registerAdapter(SeatModelAdapter());
  Hive.registerAdapter(SeatStatusModelAdapter());

  final seatBox = await Hive.openBox<SeatModel>('seats_box');
  sl.registerSingleton<Box<SeatModel>>(seatBox);

  sl.registerLazySingleton<SeatLocalService>(() => SeatLocalService(sl()));

  sl.registerLazySingleton<SeatRepository>(() => SeatRepositoryImpl(sl()));

  sl.registerLazySingleton(() => GetSeatsStreamUseCase(sl()));
  sl.registerLazySingleton(() => ToggleSeatUseCase(sl()));
  sl.registerLazySingleton(() => ConfirmReservationUseCase(sl()));
  sl.registerLazySingleton(() => ResetAllSeatsUseCase(sl()));

  sl.registerFactory<SeatReservationPageBloc>(
    () => SeatReservationPageBloc(sl(), sl(), sl(), sl()),
  );
}
