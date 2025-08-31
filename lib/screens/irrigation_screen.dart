// // import 'package:flutter/material.dart';

// // class IrrigationScreen extends StatelessWidget {
// //   const IrrigationScreen({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return const Center(
// //       child: Text("Irrigation Schedule Page 💧",
// //           style: TextStyle(fontSize: 18)),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
// import '../models/irrigation_task.dart';

// class IrrigationScreen extends StatefulWidget {
//   const IrrigationScreen({super.key});

//   @override
//   State<IrrigationScreen> createState() => _IrrigationScreenState();
// }

// class _IrrigationScreenState extends State<IrrigationScreen> {
//   final _box = Hive.box('irrigationBox');

//   List<IrrigationTask> get _tasks {
//     final raw = _box.values.toList();
//     return raw.map((e) => e as IrrigationTask).toList();
//   }

//   void _addTask() {
//     final cropCtrl = TextEditingController();
//     final noteCtrl = TextEditingController();
//     DateTime selectedTime = DateTime.now();

//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Add Irrigation Task"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(controller: cropCtrl, decoration: const InputDecoration(labelText: "Crop Name")),
//             TextField(controller: noteCtrl, decoration: const InputDecoration(labelText: "Notes")),
//             ElevatedButton(
//               onPressed: () async {
//                 final picked = await showDatePicker(
//                   context: context,
//                   initialDate: DateTime.now(),
//                   firstDate: DateTime.now(),
//                   lastDate: DateTime.now().add(const Duration(days: 365)),
//                 );
//                 if (picked != null) selectedTime = picked;
//               },
//               child: const Text("Pick Date"),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Cancel")),
//           TextButton(
//               onPressed: () {
//                 final task = IrrigationTask(
//                   cropName: cropCtrl.text,
//                   time: selectedTime,
//                   notes: noteCtrl.text,
//                 );
//                 _box.add(task);
//                 setState(() {});
//                 Navigator.pop(context);
//               },
//               child: const Text("Add")),
//         ],
//       ),
//     );
//   }

//   void _deleteTask(int index) {
//     _box.deleteAt(index);
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Irrigation Planner")),
//       body: _tasks.isEmpty
//           ? const Center(child: Text("No irrigation tasks added yet."))
//           : ListView.builder(
//               itemCount: _tasks.length,
//               itemBuilder: (_, i) {
//                 final t = _tasks[i];
//                 return Card(
//                   margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   child: ListTile(
//                     title: Text("${t.cropName} – ${t.time.day}/${t.time.month}/${t.time.year}"),
//                     subtitle: Text(t.notes),
//                     trailing: IconButton(
//                       icon: const Icon(Icons.delete, color: Colors.red),
//                       onPressed: () => _deleteTask(i),
//                     ),
//                   ),
//                 );
//               },
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _addTask,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class IrrigationScreen extends StatelessWidget {
  const IrrigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> schedules = [
      "Morning - 6:00 AM",
      "Afternoon - 1:00 PM",
      "Evening - 7:00 PM",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Irrigation Schedule"), backgroundColor: Colors.green),
      body: ListView.builder(
        itemCount: schedules.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.water_drop, color: Colors.blue),
              title: Text(schedules[index]),
              trailing: const Icon(Icons.edit),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Edit ${schedules[index]}")),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
