/// Base type for every expected failure surfaced to the UI.
class Failure implements Exception {
  const Failure(this.message);
  final String message;

  @override
  String toString() => 'Failure($message)';
}
