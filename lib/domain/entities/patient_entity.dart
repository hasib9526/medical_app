import 'package:equatable/equatable.dart';

class PatientEntity extends Equatable {
  final int? id;
  final String uuid;
  final String name;
  final String profileLabel;
  final int age;
  final String? bloodGroup;
  final List<String> allergies;
  final List<String> ongoingPrescriptions;
  final String? photoPath;

  const PatientEntity({
    this.id,
    required this.uuid,
    required this.name,
    required this.profileLabel,
    required this.age,
    this.bloodGroup,
    this.allergies = const [],
    this.ongoingPrescriptions = const [],
    this.photoPath,
  });

  @override
  List<Object?> get props =>
      [id, uuid, name, profileLabel, age, bloodGroup, allergies, ongoingPrescriptions];
}
