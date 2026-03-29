import 'package:flutter/foundation.dart';

enum MedicationFrequency { daily, twiceDaily, thriceDaly, weekly, asNeeded }

enum DoseStatus { upcoming, due, taken, missed, skipped }

@immutable
class Medication {
  const Medication({
    required this.id,
    required this.name,
    required this.genericName,
    required this.dosage,
    required this.frequency,
    required this.prescriberId,
    this.refillsRemaining = 0,
    this.daysUntilRefillNeeded,
    this.linkedPharmacyId,
    this.startDate,
    this.endDate,
    this.instructions,
    this.warnings = const [],
  });

  final String id;
  final String name;
  final String genericName;
  final String dosage;
  final MedicationFrequency frequency;
  final String prescriberId;
  final int refillsRemaining;
  final int? daysUntilRefillNeeded;
  final String? linkedPharmacyId;
  final DateTime? startDate;
  final DateTime? endDate;
  final String? instructions;
  final List<String> warnings;

  bool get isLowRefill =>
      daysUntilRefillNeeded != null && daysUntilRefillNeeded! <= 7;
}

@immutable
class DoseRecord {
  const DoseRecord({
    required this.medicationId,
    required this.scheduledTime,
    required this.status,
    this.takenTime,
    this.notes,
  });

  final String medicationId;
  final DateTime scheduledTime;
  final DoseStatus status;
  final DateTime? takenTime;
  final String? notes;
}
