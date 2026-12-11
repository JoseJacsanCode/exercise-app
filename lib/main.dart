import 'package:exercise_app/widgets/wrapper_widget.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(DefaultWidget());
}

class DefaultWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WrapperWidget(),
    );
  }
}
