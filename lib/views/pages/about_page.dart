import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:styled_widget/styled_widget.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static const route = '/Aboutpage';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: AutoSizeText('About Page'), backgroundColor: Theme.of(context).colorScheme.inversePrimary),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [AutoSizeText('This is a home page').center()],
        ),
      ),
    );
  }
}
