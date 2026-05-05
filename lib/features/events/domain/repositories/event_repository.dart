import '../../../../core/network/api_result.dart';
import '../entities/event.dart';

abstract class EventRepository {
  Future<ApiResult<List<Event>>> getEvents();
}
