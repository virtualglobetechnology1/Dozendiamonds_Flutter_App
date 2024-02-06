class MultipleLadderSupportRequest {
  bool? regMultipleLadderSupport;

  MultipleLadderSupportRequest({this.regMultipleLadderSupport});

  MultipleLadderSupportRequest.fromJson(Map<String, dynamic> json) {
    regMultipleLadderSupport = json['reg_multiple_ladder_support'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reg_multiple_ladder_support'] = regMultipleLadderSupport;
    return data;
  }
}
