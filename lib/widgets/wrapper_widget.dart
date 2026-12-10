import 'package:exercise_app/widgets/custom_appbar_widget.dart';
import 'package:material_ui/material_ui.dart';

class WrapperWidget extends StatelessWidget {
  const WrapperWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarWidget(),
    );
  }
}