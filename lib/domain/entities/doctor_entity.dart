import 'package:equatable/equatable.dart';

class DoctorEntity extends Equatable {
  final int? id;
  final String uuid;
  final int patientId;
  final String name;
  final String specialization;
  final String? chamberAddress;
  final String? phoneNumber;
  final String? email;
  final String? notes;

  const DoctorEntity({
    this.id,
    required this.uuid,
    required this.patientId,
    required this.name,
    required this.specialization,
    this.chamberAddress,
    this.phoneNumber,
    this.email,
    this.notes,
  });

  @override
  List<Object?> get props =>
      [id, uuid, patientId, name, specialization, chamberAddress, phoneNumber];
}
