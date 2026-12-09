import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hader/core/app_event.dart';
import 'package:hader/core/app_state.dart';
import 'package:hader/main_models/select_option_model.dart';
import 'package:hader/navigation/custom_navigation.dart';

class BookingBloc extends Bloc<AppEvent, AppState> {
  BookingBloc() : super(Loading()) {
    on<Update>(_update);
  }

  static BookingBloc get instance => BlocProvider.of(CustomNavigator.navigatorState.currentContext!);

  final ScrollController scrollController = ScrollController();

  /// Select Visit Type section methods
  int visitTypeValue = 1;
  onChangeVisitType(value){
    visitTypeValue = value;
    add(Update());
  }


  /// Select shift section methods
  int shiftValue = 1;
  onChangeShift(value){
    shiftValue = value;
    add(Update());
  }


  /// Staff performance section methods
  SelectOption? staffValue;
  List<SelectOption> staff = [
    SelectOption(1, "African"),
    SelectOption(2, "Indonesian"),
    SelectOption(3, "Philippines"),
  ];
  onChangeStaff(value){
    staffValue = value;
    add(Update());
  }


  /// Expert numbers section methods
  int expertsCount = 1;
  onIncreaseExpert() {
    expertsCount++;
    add(Update());
  }
  onDecreaseExpert() {
    if(expertsCount == 1) return;
    expertsCount--;
    add(Update());
  }


  /// Booking Summary Section
  bool showPackage = false;
  onShowPackage() {
    showPackage = !showPackage;
    add(Update());
  }


  _update(AppEvent event, Emitter<AppState> emit) async => emit(Start());
}