import 'package:feedu/features/sub/request_message/presentation/cubit/request_message_cubit.dart';
import 'package:feedu/features/sub/request_message/presentation/pages/circler_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CardRequestCustomWidget extends StatelessWidget {
  const CardRequestCustomWidget({
    super.key,
    required this.request,
    required this.cubit,
  });

  final dynamic request;
  final RequestMessageCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.deepPurple.withValues(alpha: 0.12),
            child: Icon(Icons.person_rounded, color: Colors.deepPurple),
          ),
          Gap(12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  request.studentFullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Gap(6),

                Text(
                  'ID: ${request.studentNationalId}',
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                ),

                SizedBox(height: 4),

                Text(
                  'Bootcamp: ${request.bootcampName}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                ),
              ],
            ),
          ),
          Gap(8),

          CirclerCustomWidget(request: request, cubit: cubit),
        ],
      ),
    );
  }
}
