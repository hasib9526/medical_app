import 'package:equatable/equatable.dart';

class VisitHistoryEntity extends Equatable {
  final int? id;
  final String uuid;
  final int patientId;
  final int doctorId;
  final DateTime visitDate;
  final String? chiefComplaint;
  final String? diagnosis;
  final String? prescriptionNotes;
  final String? followUpInstructions;
  final DateTime? nextVisitDate;

  const VisitHistoryEntity({
    this.id,
    required this.uuid,
    required this.patientId,
    required this.doctorId,
    required this.visitDate,
    this.chiefComplaint,
    this.diagnosis,
    this.prescriptionNotes,
    this.followUpInstructions,
    this.nextVisitDate,
  });

  VisitHistoryEntity copyWith({
    int? id,
    String? uuid,
    int? patientId,
    int? doctorId,
    DateTime? visitDate,
    String? chiefComplaint,
    String? diagnosis,
    String? prescriptionNotes,
    String? followUpInstructions,
    DateTime? nextVisitDate,
  }) =>
      VisitHistoryEntity(
        id: id ?? this.id,
        uuid: uuid ?? this.uuid,
        patientId: patientId ?? this.patientId,
        doctorId: doctorId ?? this.doctorId,
        visitDate: visitDate ?? this.visitDate,
        chiefComplaint: chiefComplaint ?? this.chiefComplaint,
        diagnosis: diagnosis ?? this.diagnosis,
        prescriptionNotes: prescriptionNotes ?? this.prescriptionNotes,
        followUpInstructions: followUpInstructions ?? this.followUpInstructions,
        nextVisitDate: nextVisitDate ?? this.nextVisitDate,
      );

  @override
  List<Object?> get props =>
      [id, uuid, patientId, doctorId, visitDate, diagnosis];
}
