import 'package:hslms/data/sample_data/models/content_view/module.dart';

class Course {
  String id;
  String name;
  int progress;
  String endDate;
  String remainingTime;
  List<Module> modules;

  Course({
    required this.id,
    required this.name,
    required this.progress,
    required this.endDate,
    required this.remainingTime,
    required this.modules,
  });
}
