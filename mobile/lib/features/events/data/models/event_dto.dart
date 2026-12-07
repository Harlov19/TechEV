import 'package:techev/features/events/domain/entities/tech_event.dart';

/// Data transfer object matching the v1 FastAPI JSON schema.
class EventDto {
  const EventDto({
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
  final String category;
  final String format;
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
  final String sourceType;

  factory EventDto.fromJson(Map<String, dynamic> json) {
    return EventDto(
      id: json['id'] as String,
      slug: json['slug'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      format: json['format'] as String,
      dateLabel: json['date_label'] as String,
      timeRangeLabel: json['time_range_label'] as String,
      country: (json['country'] as String?) ?? 'ET',
      region: json['region'] as String,
      city: json['city'] as String,
      subCity: json['sub_city'] as String,
      venueName: json['venue_name'] as String,
      organizerName: json['organizer_name'] as String,
      organizerVerified: (json['organizer_verified'] as bool?) ?? false,
      isFree: (json['is_free'] as bool?) ?? true,
      priceEtb: json['price_etb'] as int?,
      deadlineLabel: json['deadline_label'] as String?,
      description: json['description'] as String,
      registrationUrl: json['registration_url'] as String,
      sourceUrl: json['source_url'] as String,
      sourceType: (json['source_type'] as String?) ?? 'curated',
    );
  }

  TechEvent toEntity() {
    return TechEvent(
      id: id,
      slug: slug,
      title: title,
      category: _parseCategory(category),
      format: _parseFormat(format),
      dateLabel: dateLabel,
      timeRangeLabel: timeRangeLabel,
      country: country,
      region: region,
      city: city,
      subCity: subCity,
      venueName: venueName,
      organizerName: organizerName,
      organizerVerified: organizerVerified,
      isFree: isFree,
      priceEtb: priceEtb,
      deadlineLabel: deadlineLabel,
      description: description,
      registrationUrl: registrationUrl,
      sourceUrl: sourceUrl,
      sourceType: sourceType == 'organizer'
          ? EventSourceType.organizer
          : EventSourceType.curated,
    );
  }

  static EventCategory _parseCategory(String raw) => switch (raw) {
        'ai_ml' => EventCategory.aiMl,
        'software' => EventCategory.software,
        'hackathons' => EventCategory.hackathons,
        'startups' => EventCategory.startups,
        'cybersecurity' => EventCategory.cybersecurity,
        'workshops' => EventCategory.workshops,
        _ => EventCategory.all,
      };

  static EventFormat _parseFormat(String raw) => switch (raw) {
        'online' => EventFormat.online,
        'hybrid' => EventFormat.hybrid,
        _ => EventFormat.inPerson,
      };
}
