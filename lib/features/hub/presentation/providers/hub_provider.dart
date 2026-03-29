import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/models/ecosystem_actor.dart';

/// Provides the list of ecosystem actors centered on the patient.
/// In Phase 1 this uses seed data; in production replaces with API.
final ecosystemActorsProvider = Provider<List<EcosystemActor>>((ref) {
  return const [
    // ── Doctors (blue) ────────────────────────────────────────────────────
    EcosystemActor(
      id: 'doc_001',
      name: 'Dr. Priya Sharma',
      category: ActorCategory.provider,
      institution: 'Apollo',
      isConnected: true,
      consentGranted: true,
      dataFlowFrequency: 0.8,
    ),
    EcosystemActor(
      id: 'doc_002',
      name: 'Dr. Arjun Mehta',
      category: ActorCategory.provider,
      institution: 'Fortis',
      isConnected: true,
      consentGranted: true,
      dataFlowFrequency: 0.5,
    ),

    // ── Hospitals (green) ─────────────────────────────────────────────────
    EcosystemActor(
      id: 'hosp_001',
      name: 'Apollo Hospitals',
      category: ActorCategory.hospital,
      institution: 'Apollo',
      isConnected: true,
      consentGranted: true,
      dataFlowFrequency: 0.6,
    ),
    EcosystemActor(
      id: 'hosp_002',
      name: 'Fortis Healthcare',
      category: ActorCategory.hospital,
      institution: 'Fortis',
      isConnected: true,
      consentGranted: false,
      dataFlowFrequency: 0.1,
    ),

    // ── Labs (orange) ─────────────────────────────────────────────────────
    EcosystemActor(
      id: 'lab_001',
      name: 'Metropolis Labs',
      category: ActorCategory.lab,
      institution: 'Metropolis',
      isConnected: true,
      consentGranted: true,
      dataFlowFrequency: 0.7,
      hasAlert: true,
    ),
    EcosystemActor(
      id: 'lab_002',
      name: 'SRL Diagnostics',
      category: ActorCategory.lab,
      institution: 'SRL',
      isConnected: true,
      consentGranted: true,
      dataFlowFrequency: 0.4,
    ),

    // ── Pharmacies (purple) ───────────────────────────────────────────────
    EcosystemActor(
      id: 'pharm_001',
      name: 'MedPlus Pharmacy',
      category: ActorCategory.pharmacy,
      isConnected: true,
      consentGranted: false,
      dataFlowFrequency: 0.2,
    ),
    EcosystemActor(
      id: 'pharm_002',
      name: 'PharmEasy',
      category: ActorCategory.pharmacy,
      isConnected: true,
      consentGranted: true,
      dataFlowFrequency: 0.5,
    ),

    // ── Caregiver (pink) ──────────────────────────────────────────────────
    EcosystemActor(
      id: 'care_001',
      name: 'Anita Caregiver',
      category: ActorCategory.caregiver,
      isConnected: true,
      consentGranted: true,
      dataFlowFrequency: 0.9,
    ),
  ];
});
