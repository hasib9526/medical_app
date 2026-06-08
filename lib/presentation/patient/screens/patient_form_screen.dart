import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../domain/entities/patient_entity.dart';
import '../providers/patient_providers.dart';

class PatientFormScreen extends ConsumerStatefulWidget {
  final int? patientId;
  const PatientFormScreen({super.key, this.patientId});

  @override
  ConsumerState<PatientFormScreen> createState() => _PatientFormScreenState();
}

class _PatientFormScreenState extends ConsumerState<PatientFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  String _profileLabel = 'Self';
  String? _bloodGroup;

  static const _profileLabels = ['Self', 'Mother', 'Father', 'Spouse', 'Child', 'Other'];
  static const _bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final patient = PatientEntity(
      uuid: const Uuid().v4(),
      name: _nameCtrl.text.trim(),
      profileLabel: _profileLabel,
      age: int.parse(_ageCtrl.text.trim()),
      bloodGroup: _bloodGroup,
    );
    await ref.read(patientNotifierProvider.notifier).create(patient);
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.patientId == null ? 'New Patient' : 'Edit Patient'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Full Name'),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _ageCtrl,
              decoration: const InputDecoration(labelText: 'Age'),
              keyboardType: TextInputType.number,
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            // ignore: deprecated_member_use
            DropdownButtonFormField<String>(
              value: _profileLabel,
              decoration: const InputDecoration(labelText: 'Profile'),
              items: _profileLabels
                  .map((l) => DropdownMenuItem<String>(value: l, child: Text(l)))
                  .toList(),
              onChanged: (v) => setState(() => _profileLabel = v!),
            ),
            const SizedBox(height: 12),
            // ignore: deprecated_member_use
            DropdownButtonFormField<String>(
              value: _bloodGroup,
              decoration: const InputDecoration(labelText: 'Blood Group'),
              items: _bloodGroups
                  .map((b) => DropdownMenuItem<String>(value: b, child: Text(b)))
                  .toList(),
              onChanged: (v) => setState(() => _bloodGroup = v),
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
