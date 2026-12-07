/// Pure domain categories for Ethiopian tech events.
enum EventCategory {
  all,
  aiMl,
  software,
  hackathons,
  startups,
  cybersecurity,
  workshops,
}

/// Pure domain event attendance formats.
enum EventFormat {
  inPerson,
  online,
  hybrid,
}

/// Origin of the event record (kept intact for v2 aggregation compatibility).
enum EventSourceType {
  curated,
  organizer,
}

/// Core domain entity representing a tech event in Ethiopia.
class TechEvent {
  const TechEvent({
    required this.id,
    required this.slug,
    required this.title,
    required this.category,
    required this.format,
    required this.dateLabel,
    required this.timeRangeLabel,
    required this.country,
    required this.region,
    required this.city,
    required this.subCity,
    required this.venueName,
    required this.organizerName,
    required this.organizerVerified,
    required this.isFree,
    this.priceEtb,
    this.deadlineLabel,
    required this.description,
    required this.registrationUrl,
    required this.sourceUrl,
    required this.sourceType,
  });

  final String id;
  final String slug;
  final String title;
  final EventCategory category;
  final EventFormat format;
  final String dateLabel;
  final String timeRangeLabel;
  final String country;
  final String region;
  final String city;
  final String subCity;
  final String venueName;
  final String organizerName;
  final bool organizerVerified;
  final bool isFree;
  final int? priceEtb;
  final String? deadlineLabel;
  final String description;
  final String registrationUrl;
  final String sourceUrl;
  final EventSourceType sourceType;

  String get priceLabel => isFree ? 'Free' : '${priceEtb ?? 0} ETB';

  String get locationSummary => format == EventFormat.online
      ? 'Online · $organizerName'
      : '$subCity, $city · $venueName';
}
