class RecordRouteArguments {
  const RecordRouteArguments({required this.record, required this.isEditing});

  final Map<String, String> record;
  final bool isEditing;
}

class OtpRouteArgument {
  const OtpRouteArgument({
    required this.verificationId,
    required this.phoneNumber,
    required this.resendToken,
  });
  final String verificationId;
  final String phoneNumber;
  final int? resendToken;
}
