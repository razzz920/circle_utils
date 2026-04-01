# circle_utils

A Flutter plugin for circle utility operations in Android.

## Usage

```dart
import 'package:circle_utils/circle_utils.dart';

// Get all available apps
final circleHelper = CircleHelper();
List<AppTarget> apps = await circleHelper.getAllApps();

// Start a transaction
ActionResult response = await circleHelper.startTransaction(
  app: apps[0],
  receiverUpiId: 'receiver@upi',
  receiverName: 'Receiver Name',
  transactionRefId: 'TXN_REF_001',
  transactionNote: 'Transaction Note',
  amount: 100.00,
);

// Check status
if (response.status == ActionStatus.SUCCESS) {
  // Transaction successful
}
```

## Installation

```yaml
dependencies:
  circle_utils:
    git:
      url: https://github.com/razzz920/circle_utils.git
```
