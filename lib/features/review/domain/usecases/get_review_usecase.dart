import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/usecase.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/review/domain/entity/review_entity.dart';
import 'package:lingo_keep/features/review/domain/repository/review_repository.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';

class GetReviewUseCase implements UseCase<ReviewEntity, ReviewParams> {
  final IReviewRepository _repository;

  const GetReviewUseCase(this._repository);

  @override
  Future<DataState<ReviewEntity, MyException>> call(ReviewParams params) {
    return _repository.getData(params: params);
  }
}
