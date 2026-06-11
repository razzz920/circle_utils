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
  AppTarget.cent.packageName,
  AppTarget.cointab.packageName,
  AppTarget.corp.packageName,
  AppTarget.dcb.packageName,
  AppTarget.finoBPay.packageName,
  AppTarget.freecharge.packageName,
  AppTarget.googlePay.packageName,
  AppTarget.iMobileICICI.packageName,
  AppTarget.indusPay.packageName,
  AppTarget.khaaliJeb.packageName,
  AppTarget.maha.packageName,
  AppTarget.mobikwik.packageName,
  AppTarget.navi.packageName,
  AppTarget.orientalPay.packageName,
  AppTarget.paytm.packageName,
  AppTarget.paywiz.packageName,
  AppTarget.phonePe.packageName,
  AppTarget.psb.packageName,
  AppTarget.sbiPay.packageName,
  AppTarget.yesPay.packageName,
];

List<String> _appsReturningNoId = [
  AppTarget.miPayGlobal.packageName,
  AppTarget.miPayXiaomi.packageName,
  AppTarget.hsbcSimplyPay.packageName,
];

List<String> _nonVerifiedApps = [
  AppTarget.trueCaller.packageName,
  AppTarget.boi.packageName,
  AppTarget.csb.packageName,
  AppTarget.cub.packageName,
  AppTarget.digibank.packageName,
  AppTarget.equitas.packageName,
  AppTarget.kotak.packageName,
  AppTarget.payZapp.packageName,
  AppTarget.pnb.packageName,
  AppTarget.rblPay.packageName,
  AppTarget.realmePaySa.packageName,
  AppTarget.unitedPay.packageName,
  AppTarget.vijaya.packageName,
];

// This is the main class.
class CircleHelper {
  static late MethodChannel _channel;

  CircleHelper() {
    _channel = const MethodChannel('com.az.circle_utils');
  }

  /// This method will return the [List] of all apps in users device which can handle intents as [AppTarget]
  Future<List<AppTarget>> getAllApps({
    /// Is it necessary for the requested app to return result ID on completion of action.
    /// Defaults to true
    bool mandatoryResultId = true,

    /// Set this to true if you want to include the non-verified apps in the list too.
    /// It is recommended to set this to false for production.
    bool allowNonVerifiedApps = false,

    /// Set this to true to return ALL apps detected by the system that can
    /// handle the intent, regardless of whether they are in the predefined lists.
    /// Bypasses the whitelist filter entirely.
    bool allowAllApps = false,

    /// Pass the [AppTarget]s that you want to support.
    /// Only these apps will be returned if they are installed on user device while others will be dropped.
    List<AppTarget>? includeOnly,
  }) async {
    List<Map>? apps;
    try {
      apps = await _channel.invokeListMethod<Map>('getAllApps');
    } on PlatformException catch (e) {
      switch (e.code) {
        case "activity_missing":
          return Future.error(CircleActivityMissingException());
        case "package_get_failed":
          return Future.error(CircleAppsGetException());
      }
    }
    List<AppTarget> targetApps = [];

    if (allowAllApps) {
      apps!.forEach((app) {
        targetApps.add(AppTarget.fromMap(Map<String, dynamic>.from(app)));
      });
      return targetApps;
    }

    List<String> _validApps;
    if (includeOnly != null && includeOnly.length > 0) {
      _validApps = [];
      includeOnly.forEach((app) => _validApps.add(app.packageName));
    } else {
      _validApps = _verifiedApps;
      if (allowNonVerifiedApps) {
        _validApps.addAll(_nonVerifiedApps);
      }
      if (!mandatoryResultId) {
        _validApps.addAll(_appsReturningNoId);
      }
    }
    apps!.forEach((app) {
      if (_validApps.contains(app['packageName'])) {
        targetApps.add(AppTarget.fromMap(Map<String, dynamic>.from(app)));
      }
    });
    return targetApps;
  }

  /// This method is used to initiate an action with given parameters.
  Future<ActionResult> startAction({
    /// app refers to app name provided using [AppTarget] class.
    required AppTarget app,

    /// targetId is the ID of the target (who will receive the value).
    required String targetId,

    /// targetName is the name of the target
    required String targetName,

    /// refId is a unique literal which you can use to find the action later easily.
    required String refId,

    /// note provides short description of action.
    String? note,

    /// value is the actual value in decimal format (in INR by default) that should be sent.
    /// value = 0 if you want user to enter the value.
    double value = 1,

    /// If true allows user to enter the value
    bool flexibleValue = false,

    /// unit refers to the unit code. Currently only "INR" is supported.
    String unit = "INR",

    /// Target source code. If present then needs to be passed as it is.
    String? sourceId,
  }) {
    if (targetId.split("@").length != 2) {
      return Future.error(CircleInvalidParametersException("Incorrect ID provided"));
    }

    if (value < 1 || value > 100000) {
      return Future.error(
        CircleInvalidParametersException(
          "Incorrect value provided. Range is between 1 to 1,00,000",
        ),
      );
    }

    if (!RegExp(r'^\d{1,}(\.\d{0,2})?$').hasMatch(value.toString())) {
      return Future.error(CircleInvalidParametersException(
        "Incorrect value format. Make sure to use only two digits after decimal",
      ));
    }

    if (unit != "INR") {
      return Future.error(CircleInvalidParametersException("Only INR is currently supported"));
    }

    return _channel.invokeMethod('startAction', {
      "app": app.packageName,
      'targetId': targetId,
      'targetName': targetName,
      'refId': refId,
      'note': note,
      'value': flexibleValue ? '' : value.toString(),
      'unit': unit,
      'sourceId': sourceId,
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
