import 'package:flutter/material.dart';
import 'package:hslms/common/config/app_packages.dart' show Content, Module;

class ContentListProvider extends ChangeNotifier {
  late List<Module> _modules;

  List<Module> get modules => _modules;

  ContentListProvider() {
    // Dummy data
    List<Content> module1Content = [
      Content(
          id: 1,
          name: "Introduction to Variables",
          isFirst: true,
          isLast: false,
          isPass: true,
          isCurrent: false),
      Content(
          id: 2,
          name: "Data Types",
          isFirst: false,
          isLast: true,
          isPass: true,
          isCurrent: false),
    ];

    List<Content> module2Content = [
      Content(
          id: 1,
          name: "Conditional Statements",
          isFirst: true,
          isLast: false,
          isPass: true,
          isCurrent: false),
      Content(
          id: 2,
          name: "Loops and Iterations",
          isFirst: false,
          isLast: false,
          isPass: false,
          isCurrent: true),
      Content(
          id: 3,
          name: "Switch Statements",
          isFirst: false,
          isLast: false,
          isPass: false,
          isCurrent: false),
      Content(
          id: 4,
          name: "Flutter",
          isFirst: false,
          isLast: false,
          isPass: false,
          isCurrent: false),
      Content(
          id: 4,
          name: "Dart",
          isFirst: false,
          isLast: true,
          isPass: false,
          isCurrent: false),
    ];
    List<Content> module3Content = [
      Content(
          id: 1,
          name: "What is Consensus?",
          isFirst: true,
          isLast: false,
          isPass: true,
          isCurrent: false),
      Content(
          id: 2,
          name: "Atomic Broadcasts",
          isFirst: false,
          isLast: false,
          isPass: true,
          isCurrent: false),
      Content(
          id: 3,
          name: "Zookeeper Atomic Broadcast",
          isFirst: false,
          isLast: false,
          isPass: true,
          isCurrent: false),
      Content(
          id: 4,
          name: "Paxos and Raft",
          isFirst: false,
          isLast: false,
          isPass: false,
          isCurrent: true),
      Content(
          id: 4,
          name: "Leader Election Strategies",
          isFirst: false,
          isLast: true,
          isPass: false,
          isCurrent: false),
    ];
    List<Content> module4Content = [
      Content(
          id: 1,
          name: "What is Consensus?",
          isFirst: true,
          isLast: false,
          isPass: false,
          isCurrent: false),
      Content(
          id: 2,
          name: "Atomic Broadcasts",
          isFirst: false,
          isLast: false,
          isPass: false,
          isCurrent: false),
      Content(
          id: 3,
          name: "Zookeeper Atomic Broadcast",
          isFirst: false,
          isLast: true,
          isPass: false,
          isCurrent: false),
    ];

    _modules = [
      Module(
          id: 1,
          name: "Basics of Programming",
          progress: 50,
          content: module1Content,
          isExpanded: false),
      Module(
          id: 2,
          name: "Control Flow",
          progress: 90,
          content: module2Content,
          isExpanded: false),
      Module(
          id: 11,
          name: "Common Problems Associated with Distributed Databases",
          progress: 90,
          content: module3Content,
          isExpanded: false),
      Module(
          id: 12,
          name: "Consensus",
          progress: 90,
          content: module4Content,
          isExpanded: false),
    ];
  }

  void toggleExpansion(int index) {
    _modules[index].isExpanded = !_modules[index].isExpanded;
    notifyListeners();
  }
}
