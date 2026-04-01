import 'dart:async';

import 'package:flutter/services.dart';
import 'package:circle_utils/app_target.dart';
import 'package:circle_utils/circle_exception.dart';
import 'package:circle_utils/action_result.dart';

export 'package:circle_utils/app_target.dart';
export 'package:circle_utils/circle_exception.dart';
export 'package:circle_utils/action_result.dart';

List<String> _verifiedApps = [
  AppTarget.allBank.packageName,
  AppTarget.amazonPay.packageName,
  AppTarget.axisPay.packageName,
  AppTarget.barodaPay.packageName,
  AppTarget.bhim.packageName,
  AppTarget.centUpi.packageName,
  AppTarget.cointab.packageName,
  AppTarget.corpUpi.packageName,
  AppTarget.dcbUpi.packageName,
  AppTarget.finoBPay.packageName,
  AppTarget.freecharge.packageName,
  AppTarget.googlePay.packageName,
  AppTarget.iMobileICICI.packageName,
  AppTarget.indusPay.packageName,
  AppTarget.khaaliJeb.packageName,
  AppTarget.mahaUpi.packageName,
  AppTarget.mobikwik.packageName,
  AppTarget.orientalPay.packageName,
  AppTarget.paytm.packageName,
  AppTarget.paywiz.packageName,
  AppTarget.phonePe.packageName,
  AppTarget.psb.packageName,
  AppTarget.sbiPay.packageName,
  AppTarget.yesPay.packageName,
];

List<String> _appsReturningNoTxnId = [
  AppTarget.miPayGlobal.packageName,
  AppTarget.miPayXiaomi.packageName,
  AppTarget.hsbcSimplyPay.packageName,
];

List<String> _nonVerifiedApps = [
  AppTarget.trueCallerUPI.packageName,
  AppTarget.boiUpi.packageName,
  AppTarget.csbUpi.packageName,
  AppTarget.cubUpi.packageName,
  AppTarget.digibank.packageName,
  AppTarget.equitasUpi.packageName,
  AppTarget.kotak.packageName,
  AppTarget.payZapp.packageName,
  AppTarget.pnb.packageName,
  AppTarget.rblPay.packageName,
  AppTarget.realmePaySa.packageName,
  AppTarget.unitedUpiPay.packageName,
  AppTarget.vijayaUpi.packageName,
];

// This is the main class.
class CircleHelper {
  static late MethodChannel _channel;

  CircleHelper() {
    _channel = const MethodChannel('com.az.circle_utils');
  }

  /// This method will return the [List] of all apps in users device which can handle intents as [AppTarget]
  Future<List<AppTarget>> getAllApps({
    /// Is it necessary for the requested app to return Transaction ID on completion of transaction.
    /// Defaults to true
    bool mandatoryTransactionId = true,

    /// Set this to true if you want to include the non-verified apps in the list too.
    /// It is recommended to set this to false for production.
    bool allowNonVerifiedApps = false,

    /// Pass the [AppTarget]s that you want to support.
    /// Only these apps will be returned if they are installed on user device while others will be dropped.
    List<AppTarget>? includeOnly,
  }) async {
    List<Map>? apps;
    try {
      apps = await _channel.invokeListMethod<Map>('getAllUpiApps');
    } on PlatformException catch (e) {
      switch (e.code) {
        case "activity_missing":
          return Future.error(CircleActivityMissingException());
        case "package_get_failed":
          return Future.error(CircleAppsGetException());
      }
    }
    List<AppTarget> targetApps = [];
    List<String> _validApps;
    if (includeOnly != null && includeOnly.length > 0) {
      _validApps = [];
      includeOnly.forEach((app) => _validApps.add(app.packageName));
    } else {
      _validApps = _verifiedApps;
      if (allowNonVerifiedApps) {
        _validApps.addAll(_nonVerifiedApps);
      }
      if (!mandatoryTransactionId) {
        _validApps.addAll(_appsReturningNoTxnId);
      }
    }
    apps!.forEach((app) {
      if (_validApps.contains(app['packageName'])) {
        targetApps.add(AppTarget.fromMap(Map<String, dynamic>.from(app)));
      }
    });
    return targetApps;
  }

  /// This method is used to initiate a transaction with given parameters.
  Future<ActionResult> startTransaction({
    /// app refers to app name provided using [AppTarget] class.
    required AppTarget app,

    /// receiverUpiId is the ID of the Payee (who will receive the money).
    required String receiverUpiId,

    /// receiverName is the name of the Payee
    required String receiverName,

    /// transactionRefId is a unique literal which you can use to find the transaction later easily.
    required String transactionRefId,

    /// transactionNote provides short description of transaction.
    String? transactionNote,

    /// amount is the actual amount in decimal format (in INR by default) that should be paid.
    /// amount = 0 if you want user to enter the amount.
    double amount = 1,

    /// If true allows user to enter the amount
    bool flexibleAmount = false,

    /// currency refers to the currency code. Currently only "INR" is supported.
    String currency = "INR",

    /// url when used, MUST BE related to the particular transaction.
    String? url,

    /// Payee merchant code. If present then needs to be passed as it is.
    String? merchantId,
  }) {
    if (receiverUpiId.split("@").length != 2) {
      return Future.error(CircleInvalidParametersException("Incorrect ID provided"));
    }

    if (amount < 1 || amount > 100000) {
      return Future.error(
        CircleInvalidParametersException(
          "Incorrect amount provided. Range is between 1 to 1,00,000",
        ),
      );
    }

    if (!RegExp(r'^\d{1,}(\.\d{0,2})?$').hasMatch(amount.toString())) {
      return Future.error(CircleInvalidParametersException(
        "Incorrect amount format. Make sure to use only two digits after decimal",
      ));
    }

    if (currency != "INR") {
      return Future.error(CircleInvalidParametersException("Only INR is currently supported"));
    }

    return _channel.invokeMethod('startTransaction', {
      "app": app.packageName,
      'receiverUpiId': receiverUpiId,
      'receiverName': receiverName,
      'transactionRefId': transactionRefId,
      'transactionNote': transactionNote,
      'amount': flexibleAmount ? '' : amount.toString(),
      'currency': currency,
      'merchantId': merchantId,
    }).then((response) {
      return ActionResult(response);
    }).catchError((e) {
      switch (e.code) {
        case "app_not_installed":
          throw CircleAppNotInstalledException();

        case "null_response":
          throw CircleNullResponseException();

        case "user_canceled":
          throw CircleUserCancelledException();

        case "invalid_parameters":
          throw CircleInvalidParametersException();

        default:
          throw e;
      }
    }, test: (e) => e is PlatformException);
  }
}
