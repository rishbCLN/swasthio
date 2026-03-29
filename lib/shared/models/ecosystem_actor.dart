import 'package:flutter/foundation.dart';

/// Represents an actor in the patient's ecosystem.
/// Actors are all participants that orbit the patient node.
enum ActorCategory {
  provider,   // doctors / physicians
  lab,        // diagnostic labs
  pharmacy,   // pharmacies
  hospital,   // hospitals / clinics
  caregiver,
  insurer,
  wellness,
  emergency,
  community,
}

@immutable
class EcosystemActor {
  const EcosystemActor({
    required this.id,
    required this.name,
    required this.category,
    this.institution,
    this.avatarUrl,
    this.isConnected = false,
    this.consentGranted = false,
    this.lastInteraction,
    this.dataFlowFrequency = 0.0,
    this.hasAlert = false,
  });

  final String id;
  final String name;
  final ActorCategory category;
  final String? institution;
  final String? avatarUrl;
  final bool isConnected;
  final bool consentGranted;
  final DateTime? lastInteraction;

  /// 0.0–1.0: drives edge thickness in the graph
  final double dataFlowFrequency;

  final bool hasAlert;

  EcosystemActor copyWith({
    String? id,
    String? name,
    ActorCategory? category,
    String? institution,
    String? avatarUrl,
    bool? isConnected,
    bool? consentGranted,
    DateTime? lastInteraction,
    double? dataFlowFrequency,
    bool? hasAlert,
  }) {
    return EcosystemActor(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      institution: institution ?? this.institution,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isConnected: isConnected ?? this.isConnected,
      consentGranted: consentGranted ?? this.consentGranted,
      lastInteraction: lastInteraction ?? this.lastInteraction,
      dataFlowFrequency: dataFlowFrequency ?? this.dataFlowFrequency,
      hasAlert: hasAlert ?? this.hasAlert,
    );
  }
}
