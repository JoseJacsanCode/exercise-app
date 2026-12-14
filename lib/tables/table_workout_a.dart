import 'package:material_ui/material_ui.dart';

class TableWorkoutA extends StatelessWidget {
  const TableWorkoutA({super.key});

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
              DataCell(Text('Supino reto', style: TextStyle(fontSize: 15))),
              DataCell(Text('4', style: TextStyle(fontSize: 15))),
              DataCell(Text('10', style: TextStyle(fontSize: 15))),
              DataCell(Text('40 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
          const DataRow(
            cells: [
              DataCell(
                Text('Supino inclinado', style: TextStyle(fontSize: 15)),
              ),
              DataCell(Text('3', style: TextStyle(fontSize: 15))),
              DataCell(Text('12', style: TextStyle(fontSize: 15))),
              DataCell(Text('30 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
          const DataRow(
            cells: [
              DataCell(Text('Crucifixo', style: TextStyle(fontSize: 15))),
              DataCell(Text('3', style: TextStyle(fontSize: 15))),
              DataCell(Text('12', style: TextStyle(fontSize: 15))),
              DataCell(Text('14 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
          const DataRow(
            cells: [
              DataCell(Text('Tríceps testa', style: TextStyle(fontSize: 15))),
              DataCell(Text('3', style: TextStyle(fontSize: 15))),
              DataCell(Text('12', style: TextStyle(fontSize: 15))),
              DataCell(Text('20 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
          const DataRow(
            cells: [
              DataCell(Text('Tríceps corda', style: TextStyle(fontSize: 15))),
              DataCell(Text('3', style: TextStyle(fontSize: 15))),
              DataCell(Text('15', style: TextStyle(fontSize: 15))),
              DataCell(Text('25 kg', style: TextStyle(fontSize: 15))),
            ],
          ),
        ],
      ),
    );
  }
}
