class _CircleException implements Exception {
  final message;
  final prefix;

  _CircleException([this.message, this.prefix]);

  String toString() {
    return "$prefix: $message";
  }
}

class CircleAppNotInstalledException extends _CircleException {
  CircleAppNotInstalledException() : super("App not installed in user device.", "APP_NOT_INSTALLED");
}

class CircleInvalidParametersException extends _CircleException {
  CircleInvalidParametersException([String message = "Incorrect parameters provided for transaction"])
      : super(message, "INVALID_PARAMETERS");
}

class CircleNullResponseException extends _CircleException {
  CircleNullResponseException()
      : super("No response was received from the requested app", "NULL_RESPONSE");
}

class CircleUserCancelledException extends _CircleException {
  CircleUserCancelledException()
      : super("User cancelled the transaction by pressing back button", "USER_CANCELLED");
}

class CircleActivityMissingException extends _CircleException {
  CircleActivityMissingException() : super("Activity was destroyed for some unknown reason", "ACTIVITY_MISSING");
}

class CircleAppsGetException extends _CircleException {
  CircleAppsGetException() : super("Failed to get apps", "APP_GET_FAILED");
}
