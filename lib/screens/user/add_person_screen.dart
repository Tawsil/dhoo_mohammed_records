import 'package:flutter/material.dart';
import '../../model/person.dart';
import '../../database/database_helper.dart';

class AddPersonScreen extends StatefulWidget {
  const AddPersonScreen({super.key});

  @override
  State<AddPersonScreen> createState() => _AddPersonScreenState();
}

class _AddPersonScreenState extends State<AddPersonScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _birthCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String _status = 'شهيد';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة شخص'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'الاسم الكامل'),
                validator: (v) => v!.isEmpty ? 'الاسم مطلوب' : null,
                textDirection: TextDirection.rtl,
              ),
              TextFormField(
                controller: _birthCtrl,
                decoration: const InputDecoration(labelText: 'تاريخ الميلاد (مثال: 1410/05/20)'),
                validator: (v) => v!.isEmpty ? 'التاريخ مطلوب' : null,
                textDirection: TextDirection.rtl,
              ),
              TextFormField(
                controller: _locationCtrl,
                decoration: const InputDecoration(labelText: 'مكان السكن'),
                validator: (v) => v!.isEmpty ? 'المكان مطلوب' : null,
                textDirection: TextDirection.rtl,
              ),
              DropdownButtonFormField<String>(
                value: _status,
                items: ['شهيد', 'جريح', 'أسير'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (v) => setState(() => _status = v!),
                decoration: const InputDecoration(labelText: 'الحالة'),
              ),
              TextFormField(
                controller: _notesCtrl,
                decoration: const InputDecoration(labelText: 'ملاحظات (اختياري)'),
                maxLines: 3,
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await DatabaseHelper.instance.createPerson(
                      Person(
                        name: _nameCtrl.text,
                        birthDate: _birthCtrl.text,
                        location: _locationCtrl.text,
                        status: _status,
                        notes: _notesCtrl.text,
                      ),
                    );
                    if (context.mounted) Navigator.pop(context);
                  }
                },
                child: const Text('حفظ'),
              )
            ],
          ),
        ),
      ),
    );
  }
}