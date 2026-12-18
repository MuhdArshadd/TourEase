import 'dart:typed_data';

import 'package:flutter/services.dart';

class DemoPlace {
  const DemoPlace(
    this.id,
    this.name,
    this.asset,
    this.lat,
    this.lng,
    this.distance,
    this.rating,
  );

  final String id, name, asset, distance, rating;
  final double lat, lng;
}

const demoPlaces = [
  DemoPlace(
    '1',
    'Petronas Twin Towers',
    'petronas_twin_towers.jpg',
    3.1579,
    101.7117,
    '3.2 KM away',
    '4.9',
  ),
  DemoPlace(
    '2',
    'Klebang Beach',
    'klebang_beach.jpg',
    2.2154,
    102.1925,
    '7.5 KM away',
    '4.7',
  ),
  DemoPlace(
    '3',
    'Sunset Terengganu',
    'sunset_terengganu.jpg',
    5.33,
    103.14,
    '9.1 KM away',
    '4.8',
  ),
  DemoPlace(
    '4',
    'Coffee Haven',
    'coffee_haven.jpg',
    3.148,
    101.702,
    '2.1 KM away',
    '4.6',
  ),
  DemoPlace(
    '5',
    'Green Eats',
    'green_eats.png',
    3.137,
    101.693,
    '4.0 KM away',
    '4.5',
  ),
];

DemoPlace demoPlace(String id) => demoPlaces.firstWhere(
  (place) => place.id == id,
  orElse: () => demoPlaces.first,
);

Future<Uint8List> demoImage(String asset) async {
  final data = await rootBundle.load('assets/$asset');
  return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
}

Future<Map<String, dynamic>> demoOverview(String id) async {
  final place = demoPlace(id);
  return {
    'name': place.name,
    'places_image': await demoImage(place.asset),
    'latitude': place.lat.toString(),
    'longitude': place.lng.toString(),
    'distance': place.distance,
    'average_rating': place.rating,
    'total_rating': demoReviews(id).length.toString(),
    'is24': 'false',
    'attribute_string': 'Family friendly',
    for (final day in [
      'monday',
      'tuesday',
      'wednesday',
      'thursday',
      'friday',
      'saturday',
      'sunday',
    ]) ...{'${day}_start': '09:00', '${day}_end': '18:00'},
  };
}

class DemoEvent {
  const DemoEvent(this.name, this.asset, this.date, this.place);
  final String name, asset, date;
  final DemoPlace place;
}

final demoEvents = [
  DemoEvent(
    'Heritage Music Festival',
    'music_event.webp',
    '20 December',
    demoPlaces[0],
  ),
  DemoEvent(
    'Malaysian Culinary Weekend',
    'culinary_event.webp',
    '27 December',
    demoPlaces[1],
  ),
];

const demoQuestions = [
  {'id': '1', 'question': 'What was the name of your first pet?'},
  {'id': '2', 'question': 'In which city were you born?'},
];

final demoBusinessListings = <String, String>{
  '1': 'Jonker Walk',
  '2': 'Coffee Haven',
};
final _submittedReviews = <String, List<Map<String, dynamic>>>{};

List<Map<String, dynamic>> demoReviews(String id) => <Map<String, dynamic>>[
  ...?_submittedReviews[id],
  {
    'username': 'Demo Traveler',
    'reviewText': 'A great stop on our heritage trip.',
    'rating': 5,
  },
  {
    'username': 'Local Explorer',
    'reviewText': 'Go early for a quieter visit.',
    'rating': 4,
  },
].map((review) => {...review, 'attractionId': id}).toList();

void addDemoReview(String id, int rating, String review) {
  (_submittedReviews[id] ??= []).insert(0, {
    'username': 'You',
    'reviewText': review,
    'rating': rating,
  });
}

String demoChatReply(String message) {
  final query = message.toLowerCase();
  if (query.contains('event') || query.contains('music')) {
    return 'Try the Heritage Music Festival on 20 December or the Malaysian Culinary Weekend on 27 December. Find both on the Events tab.';
  }
  if (query.contains('food') || query.contains('coffee')) {
    return 'Try Coffee Haven for a coffee break or Green Eats for a meal. Find both in Attractions.';
  }
  if (query.contains('beach') || query.contains('sunset')) {
    return 'Try Klebang Beach in Melaka or Sunset Terengganu for an evening walk.';
  }
  return 'Start at the Petronas Twin Towers, then explore the Attractions and Events tabs. Ask me about food, beaches, or events. (Sample reply)';
}
