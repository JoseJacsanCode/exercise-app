import 'package:material_ui/material_ui.dart';

class TableWorkoutB extends StatelessWidget {
  const TableWorkoutB({super.key});

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: [
        DataColumn(
          label: const Text(
            'EXERCÍCIOS',
            style: TextStyle(color: Color(0xff5E686D)),
          ),
        ),
        DataColumn(
          label: const Text(
            'SÉRIES',
            style: TextStyle(color: Color(0xff5E686D)),
          ),
        ),
        DataColumn(
          label: const Text('REPS', style: TextStyle(color: Color(0xff5E686D))),
        ),
        DataColumn(
          label: const Text(
            'CARGA',
            style: TextStyle(color: Color(0xff5E686D)),
          ),
        ),
      ],
      rows: [],
    );
  }
}
