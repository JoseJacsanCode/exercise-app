import 'package:exercise_app/tables/table_workout_a.dart';
import 'package:exercise_app/widgets/pill_widget.dart';
import 'package:exercise_app/widgets/subtitle_widget.dart';
import 'package:exercise_app/widgets/title_widget.dart';
import 'package:material_ui/material_ui.dart';

class BWorkoutPage extends StatelessWidget {
  const BWorkoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PillWidget(typeWorkout: 'TREINO B'),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: TitleWidget(title: 'Costas e Bíceps'),
          ),
          SubtitleWidget(subTitle: '5 exercícios - cerca de 50 min'),
          SizedBox(height: 8),
          Card(
            elevation: 0,
            color: Colors.white,
            child: TableWorkoutA(),
          ),
        ],
      ),
    );
  }
}
