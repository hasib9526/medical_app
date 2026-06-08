import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

import '../../../domain/entities/visit_history_entity.dart';
import '../providers/visit_history_providers.dart';

class VisitHistoryFormScreen extends ConsumerStatefulWidget {
  final int patientId;
  final int doctorId;
  final VisitHistoryEntity? existing;

  const VisitHistoryFormScreen({
    super.key,
    required this.patientId,
    required this.doctorId,
    this.existing,
  });

  @override
  ConsumerState<VisitHistoryFormScreen> createState() =>
      _VisitHistoryFormScreenState();
}

class _VisitHistoryFormScreenState
    extends ConsumerState<VisitHistoryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _complaintCtrl = TextEditingController();
  final _diagnosisCtrl = TextEditingController();
  final _prescriptionCtrl = TextEditingController();
  final _followUpCtrl = TextEditingController();
  DateTime _visitDate = DateTime.now();
  DateTime? _nextVisitDate;

  final _dateFmt = DateFormat('dd MMM yyyy');

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    if (e != null) {
      _complaintCtrl.text = e.chiefComplaint ?? '';
      _diagnosisCtrl.text = e.diagnosis ?? '';
      _prescriptionCtrl.text = e.prescriptionNotes ?? '';
      _followUpCtrl.text = e.followUpInstructions ?? '';
      _visitDate = e.visitDate;
      _nextVisitDate = e.nextVisitDate;
    }
  }

  @override
  void dispose() {
    _complaintCtrl.dispose();
    _diagnosisCtrl.dispose();
    _prescriptionCtrl.dispose();
    _followUpCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isNextVisit}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isNextVisit ? (_nextVisitDate ?? DateTime.now()) : _visitDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      if (isNextVisit) {
        _nextVisitDate = picked;
      } else {
        _visitDate = picked;
      }
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final visit = VisitHistoryEntity(
      id: widget.existing?.id,
      uuid: widget.existing?.uuid ?? const Uuid().v4(),
      patientId: widget.patientId,
      doctorId: widget.doctorId,
      visitDate: _visitDate,
      chiefComplaint:
          _complaintCtrl.text.trim().isEmpty ? null : _complaintCtrl.text.trim(),
      diagnosis:
          _diagnosisCtrl.text.trim().isEmpty ? null : _diagnosisCtrl.text.trim(),
      prescriptionNotes: _prescriptionCtrl.text.trim().isEmpty
          ? null
          : _prescriptionCtrl.text.trim(),
      followUpInstructions:
          _followUpCtrl.text.trim().isEmpty ? null : _followUpCtrl.text.trim(),
      nextVisitDate: _nextVisitDate,
    );

    final notifier = ref.read(visitNotifierProvider(widget.patientId).notifier);
    if (widget.existing == null) {
      await notifier.create(visit);
    } else {
      await notifier.updateItem(visit);
    }

    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Visit' : 'New Visit')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Visit Date
            _DateTile(
              label: 'Visit Date',
              date: _visitDate,
              fmt: _dateFmt,
              onTap: () => _pickDate(isNextVisit: false),
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _complaintCtrl,
              decoration: const InputDecoration(
                labelText: 'Chief Complaint',
                hintText: 'e.g. Fever, Headache, Chest pain',
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _diagnosisCtrl,
              decoration: const InputDecoration(
                labelText: 'Diagnosis',
                hintText: 'e.g. Viral fever, GERD, Hypertension',
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _prescriptionCtrl,
              decoration: const InputDecoration(
                labelText: 'Prescription Notes',
                hintText: 'Medicines, dosage instructions...',
                alignLabelWithHint: true,
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _followUpCtrl,
              decoration: const InputDecoration(
                labelText: 'Follow-up Instructions',
                hintText: 'Rest, diet, lifestyle advice...',
                alignLabelWithHint: true,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 12),

            // Next Visit Date (optional)
            _DateTile(
              label: _nextVisitDate != null
                  ? 'Next Visit: ${_dateFmt.format(_nextVisitDate!)}'
                  : 'Set Next Visit Date (optional)',
              date: _nextVisitDate,
              fmt: _dateFmt,
              onTap: () => _pickDate(isNextVisit: true),
              trailing: _nextVisitDate != null
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () => setState(() => _nextVisitDate = null),
                    )
                  : null,
            ),

            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_rounded),
              label: Text(isEdit ? 'Update Visit' : 'Save Visit'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  final String label;
  final DateTime? date;
  final DateFormat fmt;
  final VoidCallback onTap;
  final Widget? trailing;

  const _DateTile({
    required this.label,
    required this.date,
    required this.fmt,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.calendar_month_rounded, color: Colors.blue),
        title: Text(
          date != null ? fmt.format(date!) : label,
          style: TextStyle(
            color: date != null
                ? Theme.of(context).colorScheme.onSurface
                : Colors.grey,
          ),
        ),
        trailing: trailing,
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: Colors.grey.shade300),
        ),
      );
}
