import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hader/core/app_event.dart';
import 'package:hader/core/app_state.dart';
import 'package:hader/features/booking/bloc/bookingBloc.dart';
import 'package:hader/features/booking/model/available_slot_model.dart';
import 'package:hader/navigation/custom_navigation.dart';
import 'package:hader/utility/date_formatter.dart';

import '../../../main_models/select_option_model.dart';
import '../../../main_widgets/custom_toast.dart';
import '../repo/available_slot_repo.dart';

class AvailableSlotBloc extends Bloc<AppEvent, AppState> {
  AvailableSlotBloc() : super(Loading()) {
    on<Update>(_update);
    on<Get>(_get);
  }

  static AvailableSlotBloc get instance => BlocProvider.of(CustomNavigator.navigatorState.currentContext!);

  AvailableSlotModel model = AvailableSlotModel();
  DateTime? startDate;

  /// Start Date section methods
  List<AvailableSlotData> selectedDays = [];
  onSelectVisitDay(index) {
    if(selectedDays.contains(model.data?[index])) {
      if(selectedDays.length == 1) return;
      selectedDays.remove(model.data?[index]);
    } else {
      selectedDays.add(model.data![index]);
    }
    add(Update());
  }

  _get(AppEvent event, Emitter<AppState> emit) async {
    selectedDays.clear();
    emit(Loading());
    try {
      Map<String, dynamic> query = {
        "StartDate" : startDate?.toYearMonthDayFormat(),
        "DistrictId" : "{043EB852-0E23-EF11-A86E-000D3ABADED5}",
        "Shift" : BookingBloc.instance.shiftValue,
        "ServiceId" : "{1CAF5938-4E06-EB11-A838-000D3ABADED5}",
        "ResourceGroupId" : "{B87FB3C9-741A-EB11-A839-000D3ABADED5}",
        "VisitHours" : "4",
        "ContactId" : "32C3EA7F-F6AF-F011-A8CF-0022489A82DC",
        "lang" : "en",
      };
      Response response = await AvailableSlotRepo.getSlots(query);
      if (response.statusCode == 200) {
        model = AvailableSlotModel.fromJson(response.data);
        if(model.data!.isEmpty) {
          emit(Empty());
        } else {
          emit(Done());
        }
      } else {
        showToast(response.data?["message"] ?? "Something went wrong, please try again");
        emit(Error());
      }
    } catch (e) {
      showToast(e.toString());
      emit(Error());
    }
  }

  _update(AppEvent event, Emitter<AppState> emit) async => emit(Start());
}