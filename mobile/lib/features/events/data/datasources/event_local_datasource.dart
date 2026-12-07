import 'package:techev/features/events/data/models/event_dto.dart';

/// Local seed data source for v1 offline preview before connecting FastAPI.
abstract interface class EventLocalDataSource {
  Future<List<EventDto>> fetchEvents();
}

class SeedEventLocalDataSource implements EventLocalDataSource {
  const SeedEventLocalDataSource();

  @override
  Future<List<EventDto>> fetchEvents() async {
    return _seedPayload.map(EventDto.fromJson).toList(growable: false);
  }

  static const List<Map<String, dynamic>> _seedPayload = [
    {
      'id': 'evt-1',
      'slug': 'addis-ai-builders-hackathon-2026',
      'title': 'Addis AI Builders Hackathon 2026',
      'category': 'hackathons',
      'format': 'in_person',
      'date_label': 'Sat, Dec 19 · 9:00 AM',
      'time_range_label': '9:00 AM – 6:00 PM EAT',
      'country': 'ET',
      'region': 'Addis Ababa',
      'city': 'Addis Ababa',
      'sub_city': 'Bole',
      'venue_name': 'Iceaddis Innovation Hub',
      'organizer_name': 'Addis AI Community',
      'organizer_verified': true,
      'is_free': true,
      'price_etb': null,
      'deadline_label': 'Closes Dec 15',
      'description':
          'A 2-day hands-on hackathon bringing together ML engineers, university students, and product builders to prototype local-language AI tools for Ethiopia.',
      'registration_url': 'https://lu.ma/addis-ai-hack',
      'source_url': 'https://t.me/addisaicommunity/412',
      'source_type': 'curated',
    },
    {
      'id': 'evt-2',
      'slug': 'gdg-addis-devfest-2026',
      'title': 'GDG Addis DevFest: Flutter & Cloud',
      'category': 'software',
      'format': 'hybrid',
      'date_label': 'Sun, Dec 20 · 1:30 PM',
      'time_range_label': '1:30 PM – 5:30 PM EAT',
      'country': 'ET',
      'region': 'Addis Ababa',
      'city': 'Addis Ababa',
      'sub_city': 'Kazanchis',
      'venue_name': 'Capital Hotel & Spa',
      'organizer_name': 'GDG Addis',
      'organizer_verified': true,
      'is_free': true,
      'price_etb': null,
      'deadline_label': null,
      'description':
          'Annual community developer festival covering cross-platform Flutter architecture, scalable FastAPI backends, and practical cloud deployments.',
      'registration_url': 'https://gdg.community.dev/gdg-addis/',
      'source_url': 'https://t.me/gdgaddis/1208',
      'source_type': 'organizer',
    },
    {
      'id': 'evt-3',
      'slug': 'practical-llm-engineering-workshop',
      'title': 'Practical LLM Engineering Workshop',
      'category': 'ai_ml',
      'format': 'online',
      'date_label': 'Wed, Dec 23 · 7:00 PM',
      'time_range_label': '7:00 PM – 8:45 PM EAT',
      'country': 'ET',
      'region': 'National',
      'city': 'Online',
      'sub_city': 'Remote',
      'venue_name': 'Google Meet (Link after signup)',
      'organizer_name': 'EthioML Guild',
      'organizer_verified': true,
      'is_free': false,
      'price_etb': 350,
      'deadline_label': 'Closes Dec 22',
      'description':
          'Evening technical workshop walking through structured extraction, RAG evaluation, and cost-efficient inference for production apps.',
      'registration_url': 'https://forms.gle/ethioml-workshop',
      'source_url': 'https://t.me/ethioml/89',
      'source_type': 'organizer',
    },
    {
      'id': 'evt-4',
      'slug': 'aau-cyber-security-ctf-meetup',
      'title': 'AAU Cyber Security & CTF Meetup',
      'category': 'cybersecurity',
      'format': 'in_person',
      'date_label': 'Sat, Dec 26 · 10:00 AM',
      'time_range_label': '10:00 AM – 3:00 PM EAT',
      'country': 'ET',
      'region': 'Addis Ababa',
      'city': 'Addis Ababa',
      'sub_city': 'Arada',
      'venue_name': 'AAU 6 Kilo Campus, Tech Hall',
      'organizer_name': 'AAU SecClub',
      'organizer_verified': false,
      'is_free': true,
      'price_etb': null,
      'deadline_label': null,
      'description':
          'Beginner-friendly Capture The Flag challenges covering web exploitation, network forensics, and secure API design for university students.',
      'registration_url': 'https://aausec.org/ctf',
      'source_url': 'https://t.me/aausecclub/304',
      'source_type': 'curated',
    },
    {
      'id': 'evt-5',
      'slug': 'addis-founder-product-pitch-night',
      'title': 'Addis Founder & Product Pitch Night',
      'category': 'startups',
      'format': 'in_person',
      'date_label': 'Tue, Dec 29 · 5:30 PM',
      'time_range_label': '5:30 PM – 8:00 PM EAT',
      'country': 'ET',
      'region': 'Addis Ababa',
      'city': 'Addis Ababa',
      'sub_city': 'Bole',
      'venue_name': 'ALX Hub, Bole Atlas',
      'organizer_name': 'Addis Startup Collective',
      'organizer_verified': true,
      'is_free': false,
      'price_etb': 200,
      'deadline_label': null,
      'description':
          'Five early-stage Ethiopian startups demo live MVPs to local founders, product designers, and angel operators, followed by open networking.',
      'registration_url': 'https://lu.ma/addis-pitch',
      'source_url': 'https://t.me/addisfounders/551',
      'source_type': 'organizer',
    },
  ];
}
