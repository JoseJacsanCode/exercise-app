import 'package:flutter/widgets.dart';

class SubtitleWidget extends StatelessWidget {

  final String _subTitle;

  const SubtitleWidget({super.key, required this._subTitle});

  @override
  Widget build(BuildContext context) {
    return Text(_subTitle, style: TextStyle(
      color: Color(0xff5E686D),
      fontSize: 15
    ),);
  }
}