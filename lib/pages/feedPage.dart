import 'package:flutter/widgets.dart';
import 'package:flutter/material.dart';

class Feedpage extends StatefulWidget {
  const Feedpage({super.key});

  @override
  State<Feedpage> createState() => _FeedpageState();
}

class _FeedpageState extends State<Feedpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("feedsection")),
    );
  }
}