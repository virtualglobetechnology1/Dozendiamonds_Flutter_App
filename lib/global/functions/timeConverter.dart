class TimeConverter {
  String convertToISTTime(String utcDateTime) {
    DateTime utcDate = DateTime.parse(utcDateTime);

    DateTime istDate = utcDate.add(Duration(hours: 5, minutes: 30));

    String istTime = "${istDate.hour.toString().padLeft(2, '0')}:"
        "${istDate.minute.toString().padLeft(2, '0')}:"
        "${istDate.second.toString().padLeft(2, '0')}";

    return istTime;
  }
}
