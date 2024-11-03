import 'package:js/js.dart';

@JS('window.history.pushState')
external void pushState(dynamic data, String title, String url);

@JS('window.history.replaceState')
external void replaceState(dynamic data, String title, String url);