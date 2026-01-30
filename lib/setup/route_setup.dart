import 'package:flutter/material.dart';
import 'package:push_notification/views/pages/about_page.dart';
import 'package:push_notification/views/pages/home_page.dart';

Map<String, Widget Function(BuildContext)> allRouteSetUp = <String, WidgetBuilder>{
  Homepage.route: (_) => const Homepage(),
  AboutPage.route: (_) => AboutPage(),
};
