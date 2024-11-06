import 'package:dozen_diamond/global/models/api_request_response.dart';

class ActiveLadderSimulationTickersResponse implements ApiRequestResponse{
  bool? status;
  String? message;
  List<Data>? data;

  ActiveLadderSimulationTickersResponse({this.status, this.message, this.data});

  @override
  ActiveLadderSimulationTickersResponse fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data().fromJson(v));
      });
    }
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data implements ApiRequestResponse{
  int? ladTickerId;
  String? ladTicker;

  Data({this.ladTickerId, this.ladTicker});

  @override
  Data fromJson(Map<String, dynamic> json) {
    ladTickerId = json['lad_ticker_id'];
    ladTicker = json['lad_ticker'];
    return this;
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['lad_ticker_id'] = this.ladTickerId;
    data['lad_ticker'] = this.ladTicker;
    return data;
  }
}

