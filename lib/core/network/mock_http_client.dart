import 'dart:convert';
import 'package:http/http.dart' as http;

class MockHttpClient {
  static const String _mockEventsResponse = '''
  [
    {
      "id": "1",
      "title": "Sunrise Yoga Session",
      "description": "Start your day with an energizing outdoor yoga session in the park.",
      "date": "2026-05-10T06:00:00Z",
      "location": "Central Park",
      "imageUrl": "https://dummyimage.com/600x400/2a9d8f/ffffff&text=Yoga",
      "category": "Yoga",
      "availableSeats": 15
    },
    {
      "id": "2",
      "title": "CrossFit Challenge",
      "description": "Push your limits in this intensive outdoor CrossFit challenge.",
      "date": "2026-05-15T18:00:00Z",
      "location": "City Gym",
      "imageUrl": "https://dummyimage.com/600x400/e76f51/ffffff&text=CrossFit",
      "category": "Gym",
      "availableSeats": 5
    },
    {
      "id": "3",
      "title": "City Marathon 2026",
      "description": "Join thousands of runners in the annual city marathon.",
      "date": "2026-06-01T07:00:00Z",
      "location": "Downtown Streets",
      "imageUrl": "https://dummyimage.com/600x400/264653/ffffff&text=Marathon",
      "category": "Marathon",
      "availableSeats": 100
    }
  ]
  ''';

  Future<http.Response> get(Uri url) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    if (url.path.contains('/events')) {
      return http.Response(_mockEventsResponse, 200, headers: {'content-type': 'application/json'});
    } else {
      return http.Response('{"error": "Not found"}', 404);
    }
  }
}
