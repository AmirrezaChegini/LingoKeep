import 'package:lingo_keep/core/error_handler/my_exception.dart';
import 'package:lingo_keep/core/utils/data_state.dart';

abstract class UseCase<T, P> {
  Future<DataState<T, MyException>> call(P params);
}