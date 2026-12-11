import 'package:material_ui/material_ui.dart';

class PillWidget extends StatelessWidget {
  final String _typeWorkout;

  const PillWidget({super.key, required this._typeWorkout});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(_typeWorkout, style: TextStyle(
        fontSize: 12,
        color: Colors.black,
        fontWeight: FontWeight.bold
      ),),
      backgroundColor: Color(0xffC6F432),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20)
      ),
      
    );
  }
}
