class Appliance {
  final String name;
  final String room;
  final double watts;
  bool isOn;

  Appliance({
    required this.name,
    required this.room,
    required this.watts,
    this.isOn = false,
  });

  void toggle() {
    isOn = !isOn;
  }
}