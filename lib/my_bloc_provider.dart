import 'package:anti_radar/features/map/presentation/bloc/radars/radars_bloc.dart';
import 'package:anti_radar/features/map/presentation/bloc/radars_by_id/radars_id_bloc.dart';
import 'package:anti_radar/features/map/presentation/bloc/radars_location_inside_location/radars_location_inside_screen_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/service_locator.dart';

class MyBlocProvider extends StatelessWidget {
  final Widget child;

  const MyBlocProvider({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RadarsBloc>(create: (context) => sl<RadarsBloc>()),
        BlocProvider<RadarsLocationInsideScreenBloc>(
          create: (context) => sl<RadarsLocationInsideScreenBloc>(),
        ),
        BlocProvider<RadarsIdBloc>(create: (context) => sl<RadarsIdBloc>()),
      ],
      child: child,
    );
  }
}
