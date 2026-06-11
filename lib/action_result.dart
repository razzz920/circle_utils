// Class to process the response of a request.
class ActionResult {
  /// It is the action ID from the response.
  String? actionId;

  /// code is the Response code. You don't particularly need to use this.
  String? code;

  /// approvalRef is the Approval reference number (target).
  /// It is optional. You may receive it as null.
  String? approvalRef;

  /// status gives the status of the action.
  /// There are three approved status: success, failure, submitted.
  /// DO NOT use the string directly. Instead use [ActionStatus]
  String? status;

  /// refId gives the action reference ID passed in input.
  String? refId;

  ActionResult(String responseString) {
    List<String> _parts = responseString.split('&');
    for (int i = 0; i < _parts.length; ++i) {
      String key = _parts[i].split('=')[0];
      String value = _parts[i].split('=')[1];
      if (key.toLowerCase() == "txnid") {
        actionId = _getValue(value);
      } else if (key.toLowerCase() == "responsecode") {
        code = _getValue(value);
      } else if (key.toLowerCase() == "approvalrefno") {
        approvalRef = _getValue(value);
      } else if (key.toLowerCase() == "status") {
        if (value.toLowerCase().contains("success"))
          status = "success";
        else if (value.toLowerCase().contains("fail"))
          status = "failure";
        else if (value.toLowerCase().contains("submit"))
          status = "submitted";
        else
          status = "other";
      } else if (key.toLowerCase() == "txnref") {
        refId = _getValue(value);
      }
    }
  }

  String? _getValue(String? s) {
    if (s == null)
      return s;
    else if (s.isEmpty)
      return null;
    else if (s.toLowerCase() == 'null')
      return null;
    else if (s.toLowerCase() == 'undefined')
      return null;
    else
      return s;
  }
}

// This class is to match the status of an action.
// It is advised to use this class to compare the status rather than doing string comparison.
class ActionStatus {
  /// SUCCESS occurs when action completes successfully.
  static const String SUCCESS = 'success';

  /// SUBMITTED occurs when action remains in pending state.
  static const String SUBMITTED = 'submitted';

  /// FAILURE occurs when action fails or user cancels it in the middle.
  static const String FAILURE = 'failure';

  /// In case status is not any of the three accepted value (by chance).
  static const String OTHER = 'other';
}
