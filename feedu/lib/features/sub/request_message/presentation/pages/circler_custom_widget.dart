import 'package:feedu/features/sub/request_message/presentation/cubit/request_message_cubit.dart';
import 'package:feedu/features/sub/request_message/presentation/pages/show_dialog_custom.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CirclerCustomWidget extends StatelessWidget {
  const CirclerCustomWidget({
    super.key,
    required this.request,
    required this.cubit,
  });

  final dynamic request;
  final RequestMessageCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          tooltip: 'Accept',
          style: IconButton.styleFrom(
            backgroundColor: Colors.green.withValues(alpha: 0.12),
          ),
          icon: const Icon(Icons.check_rounded, color: Colors.green),
          onPressed: () async {
            final confirm = await showConfirmDialog(
              context: context,
              title: 'Accept Request',
              message:
                  'Add ${request.studentFullName} to ${request.bootcampName}?',
              confirmText: 'Accept',
              color: Colors.green,
              icon: Icons.check_circle_rounded,
            );

            if (!confirm || !context.mounted) return;

            cubit.addRequestMessageMethod(
              studentId: request.studentId,
              bootcampId: request.bootcampId,
              bootcampName: request.bootcampName,
            );
          },
        ),
        Gap(6),

        IconButton(
          tooltip: 'Delete',
          style: IconButton.styleFrom(
            backgroundColor: Colors.red.withValues(alpha: 0.12),
          ),
          icon: const Icon(Icons.close_rounded, color: Colors.red),
          onPressed: () async {
            final confirm = await showConfirmDialog(
              context: context,
              title: 'Delete Request',
              message: 'Delete request from ${request.studentFullName}?',
              confirmText: 'Delete',
              color: Colors.red,
              icon: Icons.delete_rounded,
            );

            if (!confirm || !context.mounted) return;

            cubit.deleteRequestMessageMethod(
              studentId: request.studentId,
              bootcampId: request.bootcampId,
            );
          },
        ),
      ],
    );
  }
}
