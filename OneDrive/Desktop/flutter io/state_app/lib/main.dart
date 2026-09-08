import 'package:flutter/material.dart';
import 'student.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student State App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  // Create a Student object
  Student student = Student(
    id: 1,
    name: 'Raj',
    course: 'CSE',
  );

  // Convert Student object to JSON
  late Map<String, dynamic> data;

  // Convert JSON back to Student object
  late Student newStudent;

  // List for state management
  List<String> students = [];

  @override
  void initState() {
    super.initState();

    data = student.toJson();
    print(data);

    newStudent = Student.fromJson(data);
    print(newStudent.name);
  }

  // Add student to the list
  void addStudent() {
    setState(() {
      students.add('Srujana');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student State Management'),
      ),

      body: Column(
        children: [

          const SizedBox(height: 20),

          Text(
            'Student: ${newStudent.name}',
            style: const TextStyle(fontSize: 22),
          ),

          Text(
            'Course: ${newStudent.course}',
            style: const TextStyle(fontSize: 18),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: addStudent,
            child: const Text('Add Student'),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: students.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.person),
                  title: Text(students[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
