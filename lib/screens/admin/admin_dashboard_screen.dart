import 'package:flutter/material.dart';
import '../../model/person.dart';
import '../../database/database_helper.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  late Future<List<Person>> _persons;

  @override
  void initState() {
    super.initState();
    _persons = DatabaseHelper.instance.getAllPersons();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('لوحة التحكم'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() => _persons = DatabaseHelper.instance.getAllPersons()),
          )
        ],
      ),
      body: FutureBuilder<List<Person>>(
        future: _persons,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final persons = snapshot.data ?? [];
          if (persons.isEmpty) {
            return const Center(child: Text('لا توجد سجلات'));
          }
          return ListView.builder(
            itemCount: persons.length,
            itemBuilder: (context, index) {
              final p = persons[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('الحالة: ${p.status}'),
                    Text('المكان: ${p.location}'),
                    Text('الميلاد: ${p.birthDate}'),
                    if (p.notes.isNotEmpty) Text('ملاحظات: ${p.notes}'),
                  ]),
                  trailing: CircleAvatar(
                    backgroundColor: _getStatusColor(p.status),
                    radius: 6,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'شهيد': return Colors.red;
      case 'جريح': return Colors.orange;
      case 'أسير': return Colors.blue;
      default: return Colors.grey;
    }
  }
}