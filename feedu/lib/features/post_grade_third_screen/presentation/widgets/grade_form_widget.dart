import 'package:feedu/core/common/widgets/cancel_button_widget.dart';
import 'package:feedu/core/common/widgets/confirmation_button_widget.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:gap/gap.dart';

class GradeFormWidget extends StatelessWidget {
  const GradeFormWidget({
    super.key,
    required this.formKey,
    required this.gradeController,
    required this.feedbackController,
    required this.statusValue,
    required this.onStatusChanged,
    required this.showFeedback,
    required this.onToggleFeedback,
    required this.isLoading,
    required this.onCancel,
    required this.onSubmit,
  });
  final GlobalKey<FormState> formKey;
  final TextEditingController gradeController;
  final TextEditingController feedbackController;
  final String statusValue; //current status string
  final ValueChanged<String> onStatusChanged; //callback when status changes
  final bool showFeedback; //whether the feedback field is visible
  final ValueChanged<bool>
  onToggleFeedback; //toggle callback for showing/hiding feedback
  final bool isLoading;
  final VoidCallback onCancel; //called when Back is pressed
  final VoidCallback onSubmit; //called when Submit Grade is pressed
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Grade (0 - 100)', style: Theme.of(context).textTheme.bodyLarge),
          Gap(8),
          TextFormField(
            controller: gradeController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: '100 - 0',
            ),
            validator: Validators.validateGrade,
            enabled: !isLoading,
          ),
          Gap(16),

          Text('Status', style: Theme.of(context).textTheme.bodyLarge),
          Gap(8),
          DropdownButtonFormField<String>(
            initialValue: statusValue,
            items: [
              DropdownMenuItem(value: 'Accepted', child: Text('Accepted ✅')),
              DropdownMenuItem(
                value: 'Accepted with a clap',
                child: Text('Accepted with a clap 👏'),
              ),
              DropdownMenuItem(
                value: 'Accepted with a notice',
                child: Text('Accepted with a notice ⚠️'),
              ),
              DropdownMenuItem(
                value: 'rejected',
                child: Text('rejected 🙅‍♂️'),
              ),
            ],
            onChanged: isLoading
                ? null
                : (v) {
                    if (v != null) onStatusChanged(v);
                  },
            decoration: InputDecoration(border: OutlineInputBorder()),
          ),
          Gap(16),

          // Feedback toggle
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('Add Feedback (Optional)'),
            value: showFeedback,
            onChanged: isLoading ? null : onToggleFeedback,
            activeThumbColor: Theme.of(context).colorScheme.primary,
          ),

          if (showFeedback) ...[
            Gap(8),
            Text(
              'Feedback (optional)',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Gap(8),
            TextFormField(
              controller: feedbackController,
              onTapOutside: (event) => FocusScope.of(context).unfocus(),
              maxLines: 4,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: '…Write feedback',
              ),
              enabled: !isLoading,
            ),
          ],
          Gap(24),
          Row(
            children: [
              Expanded(
                child: CancelButtonWidget(
                  onPressed: isLoading ? null : onCancel,
                  buttonLabel: 'Back',
                  isStudent: false,
                ),
              ),
              Gap(12),
              Expanded(
                child: ConfirmationButtonWidget(
                  onPressed: isLoading ? null : onSubmit,
                  buttonLabel: isLoading ? 'Submitting...' : 'Submit Grade',
                  isStudent: false,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
