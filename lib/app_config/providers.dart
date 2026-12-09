import 'package:hader/features/booking/bloc/available_slot_bloc.dart';
import 'package:provider/single_child_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/booking/bloc/bookingBloc.dart';

abstract class ProviderList {
  static List<SingleChildWidget> providers = [
    BlocProvider<AvailableSlotBloc>(create: (_) => AvailableSlotBloc()),
    BlocProvider<BookingBloc>(create: (_) => BookingBloc()),
  ];
}