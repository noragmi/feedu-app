import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/sub/cardinfodashboard/presentation/cubit/cardinfodashboard_cubit.dart';


class CardinfodashboardFeatureWidget extends StatelessWidget {
  const CardinfodashboardFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CardinfodashboardCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<CardinfodashboardCubit>();
          return Column(children: [
              
              ],
            );
        },
      ),
    );
  }
}
