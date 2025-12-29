import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parity_cube_project/core/network/network_checker.dart';
import 'package:parity_cube_project/d_injection/dependency_injection.dart';
import 'package:parity_cube_project/features/presentation/bloc/feature_deal/feature_deal_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/feature_deal/feature_deal_event.dart';
import 'package:parity_cube_project/features/presentation/bloc/navigation/navigation_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/popular_deal/popular_deal_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/popular_deal/popular_deal_event.dart';
import 'package:parity_cube_project/features/presentation/bloc/top_deal/top_deal_bloc.dart';
import 'package:parity_cube_project/features/presentation/bloc/top_deal/top_deal_event.dart';
import 'package:parity_cube_project/features/presentation/pages/login_welcome/welcome_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setup();
  NetworkChecker().initialize();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<NavigationBloc>(create: (_) => getIt<NavigationBloc>()),
        BlocProvider<TopDealBloc>(
          create: (_) => getIt<TopDealBloc>()..add(LoadTopDeals(1, 10)),
        ),
        BlocProvider<PopularDealBloc>(
          create: (_) => getIt<PopularDealBloc>()..add(LoadPopularDeals(1, 10)),
        ),
        BlocProvider<FeaturedDealBloc>(
          create:
              (_) => getIt<FeaturedDealBloc>()..add(LoadFeaturedDeals(1, 10)),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription<List<ConnectivityResult>>? subscription;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    subscription?.cancel();
    NetworkChecker().dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: WelcomeScreen(),
    );
  }
}
