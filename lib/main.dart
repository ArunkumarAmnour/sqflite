import 'package:flutter/material.dart';
import 'package:sqf_lite/add_data.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AddData(),
    );
  }
}

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key});
//
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }
//
// class _MyHomePageState extends State<MyHomePage> {
//
//   List<Map<String, dynamic>> users = [];
//
//   Future<void> loadUsers() async {
//     users = await DatabaseHelper().getUsers();
//
//     setState(() {});
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     loadUsers();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//     appBar: AppBar(
//     title: const Text('Sqflite CRUD'),
//     ),
//
//     body: Column(
//     children: [
//
//     const SizedBox(height: 20),
//
//     ElevatedButton(
//     onPressed: () async {
//
//     await DatabaseHelper().insertUser();
//
//     await loadUsers();
//
//     },
//     child: const Text(
//     'Insert Data',
//     ),
//     ),
//
//     const SizedBox(height: 20),
//
//     Expanded(
//     child: ListView.builder(
//     itemCount: users.length,
//     itemBuilder: (context, index) {
//     return Card(
//     child: ListTile(
//     title: Text(users[index]['name'],),
//     subtitle: Text(users[index]['age'].toString(),
//     ),
//
//     trailing: IconButton(
//     onPressed: () async {
//       await DatabaseHelper().deleteUser(users[index]['id'],);
//
//        await loadUsers();
//
//     },
//     icon: const Icon(
//     Icons.delete,
//     ),
//     ),
//
//     ),
//     );
//
//     },
//         ),
//     ),
//
//     ],
//          ),
//     );
//
//   }
// }
