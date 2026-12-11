import 'package:flutter/widgets.dart';

class TitleWidget extends StatelessWidget {

  final String _title;

  const TitleWidget({super.key, required this._title});

  @override
  Widget build(BuildContext context) {
    return Text(_title, style: TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.bold
    ),);
  }
}