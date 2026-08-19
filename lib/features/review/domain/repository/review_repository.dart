import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';
import 'package:lingo_keep/features/review/domain/entity/review_entity.dart';
import 'package:lingo_keep/features/review/params/review_params.dart';

abstract class IReviewRepository {
  Future<DataState<ReviewEntity, MyException>> getData({required ReviewParams params});
}
