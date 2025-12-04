abstract class CounterState {}

class CounterLoading extends CounterState {}
class CounterLoaded extends CounterState {
  final int counterValue;
  CounterLoaded(this.counterValue);
}
class CounterError extends CounterState {
  final String message;
  CounterError(this.message);
}