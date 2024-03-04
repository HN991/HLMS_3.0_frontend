import 'package:hslms/common/config/app_packages.dart'
    show MyIndividualProgressBarData;

class MyProgressBarData {
  final double monProgress;
  final double tueProgress;
  final double wedProgress;
  final double thrProgress;
  final double friProgress;
  final double satProgress;
  final double sunProgress;

  MyProgressBarData({
    required this.monProgress,
    required this.tueProgress,
    required this.wedProgress,
    required this.thrProgress,
    required this.friProgress,
    required this.satProgress,
    required this.sunProgress,
  });

  List<MyIndividualProgressBarData> barData = [];

  void initializeBarData() {
    barData = [
      MyIndividualProgressBarData(x: 0, y: monProgress),
      MyIndividualProgressBarData(x: 1, y: tueProgress),
      MyIndividualProgressBarData(x: 2, y: wedProgress),
      MyIndividualProgressBarData(x: 3, y: thrProgress),
      MyIndividualProgressBarData(x: 4, y: friProgress),
      MyIndividualProgressBarData(x: 5, y: satProgress),
      MyIndividualProgressBarData(x: 6, y: sunProgress),
    ];
  }
}
