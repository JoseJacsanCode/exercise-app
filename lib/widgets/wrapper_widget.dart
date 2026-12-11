import 'dart:ui';

import 'package:exercise_app/pages/a_workout_page.dart';
import 'package:exercise_app/pages/b_workout_page.dart';
import 'package:exercise_app/pages/c_workout_page.dart';
import 'package:exercise_app/widgets/custom_appbar_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class WrapperWidget extends StatefulWidget {
  const WrapperWidget({super.key});

  @override
  State<WrapperWidget> createState() => _WrapperWidgetState();
}

class _WrapperWidgetState extends State<WrapperWidget> {
  final List<Widget> _workouts = const [
    AWorkoutPage(),
    BWorkoutPage(),
    CWorkoutPage(),
  ];

  final _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F6F4),
      appBar: CustomAppbarWidget(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.touch,
                    PointerDeviceKind.trackpad,
                  },
                ),
                child: PageView(
                  controller: _controller,
                  children: _workouts),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SmoothPageIndicator(
                controller: _controller,
                count: _workouts.length,
                effect: const WormEffect(
                  activeDotColor: Color(0xffC6F432),
                  dotHeight: 12,
                  dotWidth: 12
                ),
                
              ),
            ),
          ],
        ),
      ),
    );
  }
}
