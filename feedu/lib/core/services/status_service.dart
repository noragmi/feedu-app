import 'package:flutter/material.dart';
import 'package:feedu/core/common/enums/submission_status.dart';
import 'package:feedu/core/common/models/status_info.dart';

class StatusService {
  StatusService._();
  //This method configures the status chip appearance
  static StatusInfo getStatusInfo(SubmissionStatus status) {
    return switch (status) {
      SubmissionStatus.notAccepted => StatusInfo('New', Colors.grey),
      SubmissionStatus.accepted => StatusInfo('Accepted', Colors.blue),
      SubmissionStatus.submitted => StatusInfo('Submitted', Colors.green),
      SubmissionStatus.missed => StatusInfo('Missed', Colors.red),
    };
  }
}
