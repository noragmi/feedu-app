import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/sub/request_message/presentation/pages/card_request_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/request_message/presentation/cubit/request_message_cubit.dart';
import 'package:feedu/features/sub/request_message/presentation/cubit/request_message_state.dart';

class RequestMessageFeatureWidget extends StatelessWidget {
  const RequestMessageFeatureWidget({super.key, required this.bootcampId});
  final String bootcampId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          RequestMessageCubit(GetIt.I.get())..getRequestMessagesMethod(bootcampId: bootcampId),
      child: BlocBuilder<RequestMessageCubit, RequestMessageState>(
        builder: (context, state) {
          final cubit = context.read<RequestMessageCubit>();

          if (state is RequestMessageLoadingState) {
            return Center(child: LoadingWidget());
          }

          if (state is RequestMessageErrorState) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }

          if (state is RequestMessageSuccessState) {// here the empty widget 
            if (state.requests.isEmpty) {
              return Center(
                child: Text(
                  'No requests yet',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              );
            }

            return SizedBox(// here cause no limit ti git out of box 
              height: MediaQuery.of(context).size.height * 0.65,
              child: RefreshIndicator.adaptive(
                onRefresh: () async {
                  await cubit.getRequestMessagesMethod(bootcampId: bootcampId);
                },
                child: ListView.separated(
                  padding: EdgeInsets.all(16),
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: state.requests.length,
                  separatorBuilder: (_, __) => SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final request = state.requests[index];

                    return CardRequestCustomWidget(
                      request: request,
                      cubit: cubit,
                    );
                  },
                ),
              ),
            );
          }

          return SizedBox.shrink();
        },
      ),
    );
  }
}