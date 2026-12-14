import 'package:material_ui/material_ui.dart';

class TableWorkoutB extends StatelessWidget {
  const TableWorkoutB({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(
            label: Text(
              'EXERCÍCIOS',
              style: TextStyle(color: Color(0xff5E686D)),
            ),
          ),
          DataColumn(
            label: Text('SÉRIES', style: TextStyle(color: Color(0xff5E686D))),
          ),
          DataColumn(
            label: Text('REPS', style: TextStyle(color: Color(0xff5E686D))),
          ),
          DataColumn(
            label: Text('CARGA', style: TextStyle(color: Color(0xff5E686D))),
          ),
        ],
        rows: [
          const DataRow(
            cells: [
              DataCell(Text('Puxada frontal', style: TextStyle(fontSize: 15))),
              DataCell(Text('4', style: TextStyle(fontSize: 15))),
              DataCell(Text('10', style: TextStyle(fontSize: 15))),
              DataCell(Text('50 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
          const DataRow(
            cells: [
              DataCell(Text('Remada curvada', style: TextStyle(fontSize: 15))),
              DataCell(Text('3', style: TextStyle(fontSize: 15))),
              DataCell(Text('12', style: TextStyle(fontSize: 15))),
              DataCell(Text('35 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
          const DataRow(
            cells: [
              DataCell(Text('Remada baixa', style: TextStyle(fontSize: 15))),
              DataCell(Text('3', style: TextStyle(fontSize: 15))),
              DataCell(Text('12', style: TextStyle(fontSize: 15))),
              DataCell(Text('45 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
          const DataRow(
            cells: [
              DataCell(Text('Rosca direita', style: TextStyle(fontSize: 15))),
              DataCell(Text('3', style: TextStyle(fontSize: 15))),
              DataCell(Text('12', style: TextStyle(fontSize: 15))),
              DataCell(Text('20 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
          const DataRow(
            cells: [
              DataCell(Text('Rosca martelo', style: TextStyle(fontSize: 15))),
              DataCell(Text('3', style: TextStyle(fontSize: 15))),
              DataCell(Text('12', style: TextStyle(fontSize: 15))),
              DataCell(Text('12 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
        ],
      ),
    );
  }
}
