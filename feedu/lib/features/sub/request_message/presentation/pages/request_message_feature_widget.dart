import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/sub/request_message/presentation/pages/show_dialog_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:feedu/features/sub/request_message/presentation/cubit/request_message_cubit.dart';
import 'package:feedu/features/sub/request_message/presentation/cubit/request_message_state.dart';

class RequestMessageFeatureWidget extends StatelessWidget {
  const RequestMessageFeatureWidget({super.key});
// if the data is excist or not and the error message change it 
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          RequestMessageCubit(GetIt.I.get())..getRequestMessagesMethod(),
      child: BlocBuilder<RequestMessageCubit, RequestMessageState>(
        builder: (context, state) {
          final cubit = context.read<RequestMessageCubit>();

          if (state is RequestMessageLoadingState) {
            return const Center(child: LoadingWidget());
          }

          if (state is RequestMessageErrorState) {
            return Center(
              child: Text(
                state.message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state is RequestMessageSuccessState) {
            if (state.requests.isEmpty) {
              return const Center(child: Text('No requests yet'));
            }

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.requests.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final request = state.requests[index];

                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text(
                      request.studentFullName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                       '' 'National ID: ${request.studentNationalId}\nBootcamp: ${request.bootcampName}\n ''',
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.check_circle,
                            color: Colors.green,
                          ),
                          onPressed: () async {
                            final confirm = await showAppConfirmDialog(
                              context: context,
                              title: 'Accept Request',
                              message:
                                  'Are you sure you want to add this student to the bootcamp?',
                              confirmText: 'Accept',
                              confirmColor: Colors.green,
                            );

                            if (!confirm || !context.mounted) return;

                            cubit.addRequestMessageMethod(
                              studentId: request.studentId,
                              bootcampId: request.bootcampId,
                              bootcampName: request.bootcampName,
                            );
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.remove_circle,
                            color: Colors.red,
                          ),
                          onPressed: () async {
                            final confirm = await showAppConfirmDialog(
                              context: context,
                              title: 'Delete Request',
                              message:
                                  'Are you sure you want to delete this request?',
                              confirmText: 'Delete',
                              confirmColor: Colors.red,
                            );

                            if (!confirm || !context.mounted) return;

                            cubit.deleteRequestMessageMethod(
                              studentId: request.studentId,
                              bootcampId: request.bootcampId,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}