# circle_utils

A Flutter plugin for circle utility operations in Android.

## Usage

```dart
import 'package:circle_utils/circle_utils.dart';

// Get all available apps
final circleHelper = CircleHelper();
List<AppTarget> apps = await circleHelper.getAllApps();

// Start an action
ActionResult response = await circleHelper.startAction(
  app: apps[0],
  targetId: 'target@upi',
  targetName: 'Target Name',
  refId: 'REF_001',
  note: 'Action Note',
  value: 100.00,
);

// Check status
if (response.status == ActionStatus.SUCCESS) {
  // Action successful
}
```

## Installation

```yaml
dependencies:
  circle_utils:
    git:
      url: https://github.com/razzz920/circle_utils.git
```
