class ReturnResult {
  const ReturnResult({
    required this.state,
    this.message = '',
  });

  const ReturnResult.ok([this.message = '']) : state = true;

  const ReturnResult.fail([this.message = '']) : state = false;

  final bool state;
  final String message;

  @override
  String toString() => 'ReturnResult(state: $state, message: $message)';
}
