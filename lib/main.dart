import 'package:flutter/material.dart';

const nama = 'M. Azwan Zulvan';
const programStudi = 'D4 Teknik Komputer';
const semester = 3;
const minat = ['Mobile Project Management'];

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: ProfilPage()),
  );
}

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5FA),
      body: ListView(
        children: [
          Container(
            color: const Color(0xFF1A4F9C),
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: Colors.white,
                  child: Text(nama[0], style: const TextStyle(fontSize: 40)),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Halo, saya $nama!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const Card(
            margin: EdgeInsets.all(16),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.school),
                  title: Text('Program Studi'),
                  subtitle: Text(programStudi),
                ),
                ListTile(
                  leading: Icon(Icons.calendar_month),
                  title: Text('Semester'),
                  subtitle: Text('$semester'),
                ),
              ],
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [for (final m in minat) Chip(label: Text(m))],
          ),
        ],
      ),
    );
  }
}
