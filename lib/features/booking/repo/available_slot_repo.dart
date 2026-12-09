import '../../../app_config/end_points.dart';
import '../../../network/network_layer.dart';

abstract class AvailableSlotRepo {
  static Future getSlots(Map<String, dynamic> query) async {
    return await Network().request(
      Endpoints.AVAILABLE_SLOT,
      method: ServerMethods.GET,
      query: query,
    );
  }
}