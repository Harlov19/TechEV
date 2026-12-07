import 'package:flutter/material.dart';
import 'package:techev/core/ui/status_pill.dart';
import 'package:techev/features/events/domain/entities/tech_event.dart';

/// Maps pure domain event enums to Flutter UI labels, icons, and pill tones.
abstract final class EventUiMapper {
  static String categoryLabel(EventCategory category) => switch (category) {
        EventCategory.all => 'All',
        EventCategory.aiMl => 'AI / ML',
        EventCategory.software => 'Software',
        EventCategory.hackathons => 'Hackathons',
        EventCategory.startups => 'Startups',
        EventCategory.cybersecurity => 'Cybersecurity',
        EventCategory.workshops => 'Workshops',
      };

  static IconData categoryIcon(EventCategory category) => switch (category) {
        EventCategory.all => Icons.grid_view_rounded,
        EventCategory.aiMl => Icons.auto_awesome_rounded,
        EventCategory.software => Icons.code_rounded,
        EventCategory.hackathons => Icons.bolt_rounded,
        EventCategory.startups => Icons.rocket_launch_rounded,
        EventCategory.cybersecurity => Icons.shield_outlined,
        EventCategory.workshops => Icons.build_outlined,
      };

  static String formatLabel(EventFormat format) => switch (format) {
        EventFormat.inPerson => 'In-Person',
        EventFormat.online => 'Online',
        EventFormat.hybrid => 'Hybrid',
      };

  static StatusPillTone formatTone(EventFormat format) => switch (format) {
        EventFormat.inPerson => StatusPillTone.physical,
        EventFormat.online => StatusPillTone.online,
        EventFormat.hybrid => StatusPillTone.online,
      };
}
