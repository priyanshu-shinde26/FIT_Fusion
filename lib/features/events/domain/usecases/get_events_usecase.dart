import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/event.dart';
import '../repositories/event_repository.dart';

class GetEventsUseCase implements UseCase<ApiResult<List<Event>>, NoParams> {
  final EventRepository repository;

  GetEventsUseCase(this.repository);

  @override
  Future<ApiResult<List<Event>>> call(NoParams params) {
    return repository.getEvents();
  }
}
