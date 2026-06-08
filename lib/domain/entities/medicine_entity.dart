import 'package:equatable/equatable.dart';

class MedicineEntity extends Equatable {
  final int? id;
  final String uuid;
  final String brandName;
  final String genericName;
  final String manufacturer;
  final String strength;
  final String form;
  final List<String> indications;
  final List<String> sideEffects;
  final List<String> contraindications;
  final String adultDosage;
  final String? childDosage;
  final String? fdaPregnancyCategory;
  final String? storageInstructions;
  final bool isOtc;
  // Space-separated bilingual tokens: "napa নাপা paracetamol প্যারাসিটামল"
  final String searchTokens;

  const MedicineEntity({
    this.id,
    required this.uuid,
    required this.brandName,
    required this.genericName,
    required this.manufacturer,
    required this.strength,
    required this.form,
    required this.indications,
    required this.sideEffects,
    required this.contraindications,
    required this.adultDosage,
    this.childDosage,
    this.fdaPregnancyCategory,
    this.storageInstructions,
    this.isOtc = false,
    this.searchTokens = '',
  });

  @override
  List<Object?> get props =>
      [id, uuid, brandName, genericName, manufacturer, strength, form];
}
