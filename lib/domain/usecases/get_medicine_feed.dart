import '../../core/usecase/usecase.dart';
import '../entities/feed_data.dart';
import '../repositories/medical_repository.dart';

class GetMedicineFeed implements UseCase<FeedData, NoParams> {
  final MedicalRepository repository;

  GetMedicineFeed(this.repository);

  @override
  Future<FeedData> call(NoParams params) async {
    return await repository.getMedicineFeed();
  }
}