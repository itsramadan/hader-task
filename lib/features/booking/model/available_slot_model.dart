class AvailableSlotModel {
  bool? state;
  List<AvailableSlotData>? data;
  String? message;

  AvailableSlotModel({this.state, this.data, this.message});

  AvailableSlotModel.fromJson(Map<String, dynamic> json) {
    state = json['state'];
    if (json['data'] != null) {
      data = <AvailableSlotData>[];
      json['data'].forEach((v) {
        data!.add(new AvailableSlotData.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['state'] = this.state;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    return data;
  }
}

class AvailableSlotData {
  String? date;
  String? dayName;
  int? shiftBit;
  String? shiftName;
  int? available;

  AvailableSlotData(
      {this.date, this.dayName, this.shiftBit, this.shiftName, this.available});

  AvailableSlotData.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    dayName = json['dayName'];
    shiftBit = json['shiftBit'];
    shiftName = json['shiftName'];
    available = json['available'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['dayName'] = this.dayName;
    data['shiftBit'] = this.shiftBit;
    data['shiftName'] = this.shiftName;
    data['available'] = this.available;
    return data;
  }
}
