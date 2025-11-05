import 'package:flutter/material.dart';

void main() {
  runApp(const StudentGradeBookApp());
}

class Student {
  final String name;
  final String subject;
  final double grade;

  const Student({
    required this.name,
    required this.subject,
    required this.grade,
  });
}

class StudentGradeBookApp extends StatelessWidget {
  const StudentGradeBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Grade Book',
      home: StudentGradeBookHome(),
    );
  }
}

class StudentGradeBookHome extends StatefulWidget {
  const StudentGradeBookHome({super.key});

  @override
  State<StudentGradeBookHome> createState() => _StudentGradeBookHomeState();
}

class _StudentGradeBookHomeState extends State<StudentGradeBookHome> {
  final List<Student> _students = [
    const Student(name: 'Alice Johnson', subject: 'Math', grade: 92),
    const Student(name: 'Bob Smith', subject: 'Science', grade: 85),
    const Student(name: 'Charlie Brown', subject: 'English', grade: 78),
  ];

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _gradeController = TextEditingController();

  void _addStudent() {
    if (_nameController.text.isEmpty ||
        _subjectController.text.isEmpty ||
        _gradeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields!"),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() {
      _students.add(Student(
        name: _nameController.text,
        subject: _subjectController.text,
        grade: double.parse(_gradeController.text),
      ));
    });

    _nameController.clear();
    _subjectController.clear();
    _gradeController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Student added successfully!"),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showGradeDialog(Student student) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Icon(Icons.check_circle_outline,
            color: Colors.green, size: 50),
        content: Text(
          '${student.name} scored ${student.grade} in ${student.subject}!',
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB23A48),
            ),
            onPressed: () => Navigator.pop(context),
            child: const Text('OK', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCEFF2),
      appBar: AppBar(
        title: const Text(
          'Student Grade Book',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFB23A48),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Add New Student",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFFB23A48),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Student Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _subjectController,
                decoration: const InputDecoration(
                  labelText: "Subject",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _gradeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Grade",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: ElevatedButton(
                  onPressed: _addStudent,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB23A48),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text(
                    "Add Student",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Divider(),
              const Text(
                "Student List",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFFB23A48),
                ),
              ),
              const SizedBox(height: 10),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _students.length,
                itemBuilder: (context, index) {
                  final s = _students[index];
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFFB23A48),
                        child: Text(
                          s.name[0],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(s.name),
                      subtitle:
                          Text('${s.subject} | Grade: ${s.grade}'),
                      trailing: ElevatedButton(
                        onPressed: () => _showGradeDialog(s),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20)),
                        ),
                        child: const Text(
                          "View Grade",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
