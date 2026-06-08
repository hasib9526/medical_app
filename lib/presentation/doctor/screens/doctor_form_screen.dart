import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../domain/entities/doctor_entity.dart';
import '../providers/doctor_providers.dart';

class DoctorFormScreen extends ConsumerStatefulWidget {
  final int patientId;
  final int? doctorId; // non-null when editing an existing doctor
  const DoctorFormScreen({super.key, required this.patientId, this.doctorId});

  @override
  ConsumerState<DoctorFormScreen> createState() => _DoctorFormScreenState();
}

class _DoctorFormScreenState extends ConsumerState<DoctorFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _specCtrl = TextEditingController();
  final _chamberCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _specCtrl.dispose();
    _chamberCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final doctor = DoctorEntity(
      id: widget.doctorId,
      uuid: const Uuid().v4(),
      patientId: widget.patientId,
      name: _nameCtrl.text.trim(),
      specialization: _specCtrl.text.trim(),
      chamberAddress: _chamberCtrl.text.trim().isEmpty
          ? null
          : _chamberCtrl.text.trim(),
      phoneNumber:
          _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim(),
    );
    final notifier = ref.read(doctorNotifierProvider(widget.patientId).notifier);
    if (widget.doctorId == null) {
      await notifier.create(doctor);
    } else {
      await notifier.updateItem(doctor);
    }
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.doctorId == null ? 'Add Doctor' : 'Edit Doctor')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Doctor Name'),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _specCtrl,
              decoration: const InputDecoration(labelText: 'Specialization'),
              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _chamberCtrl,
              decoration: const InputDecoration(labelText: 'Chamber Address'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phoneCtrl,
              decoration: const InputDecoration(labelText: 'Phone Number'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('Save Doctor')),
          ],
        ),
      ),
    );
  }
}
