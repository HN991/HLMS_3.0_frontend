import 'package:hslms/data/sample_data/models/content_view/content.dart';

class Module {
  int id;
  String name;
  int progress;
  List<Content> content;
  bool isExpanded;

  Module({
    required this.id,
    required this.name,
    required this.progress,
    required this.content,
    required this.isExpanded,
  });

  int getContentLength() {
    return content.length;
  }

  int getPassCount() {
    return content.where((item) => item.isPass).length;
  }
}
