import 'dart:convert';
import '../../../../core/error/failures.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/network/mock_http_client.dart';
import '../domain/entities/event.dart';
import '../domain/repositories/event_repository.dart';
import 'models/event_model.dart';

class EventRepositoryImpl implements EventRepository {
  final MockHttpClient client;

  EventRepositoryImpl(this.client);

  @override
  Future<ApiResult<List<Event>>> getEvents() async {
    try {
      final response = await client.get(Uri.parse('https://api.fitevent.com/v1/events'));
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        final List<Event> events = jsonList.map((json) => EventModel.fromJson(json)).toList();
        return ApiResult.success(events);
      } else {
        return ApiResult.failure(ServerFailure('Server Error: ${response.statusCode}'));
      }
    } catch (e) {
      return ApiResult.failure(NetworkFailure(e.toString()));
    }
  }
}
