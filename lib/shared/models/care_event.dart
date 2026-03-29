import 'package:flutter/foundation.dart';

enum CareEventType {
  appointment,
  medication,
  labOrder,
  labResult,
  vital,
  alert,
  note,
  prescription,
  procedure,
}

enum CareEventSeverity { info, warning, critical }

@immutable
class CareEvent {
  const CareEvent({
    required this.id,
    required this.type,
    required this.title,
    required this.timestamp,
    this.summary,
    this.actorId,
    this.actorName,
    this.severity = CareEventSeverity.info,
    this.attachmentCount = 0,
    this.isPinned = false,
    this.relatedEventIds = const [],
  });

  final String id;
  final CareEventType type;
  final String title;
  final DateTime timestamp;
  final String? summary;
  final String? actorId;
  final String? actorName;
  final CareEventSeverity severity;
  final int attachmentCount;
  final bool isPinned;
  final List<String> relatedEventIds;

  bool get isFuture => timestamp.isAfter(DateTime.now());
}
