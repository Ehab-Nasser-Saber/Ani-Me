import '../error/failures.dart';
import 'failures.dart';

String mapFailureToMessage(Failure failure) {
  return switch (failure) {
    ServerFailure() => serverFailureMessage,
    RateLimitFailure() => rateLimitFailureMessage,
    EmptyCacheFailure() => emptyCacheFailureMessage,
    OfflineFailure() => offlineFailureMessage,
    _ => "Unexpected error, please try again later.",
  };
}
