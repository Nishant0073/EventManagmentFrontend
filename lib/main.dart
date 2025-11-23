import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:knowevent/bloc/events_bloc.dart';
import 'package:knowevent/home/home_page.dart';
import 'package:knowevent/repositories/event_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => EventRepository(),
      child: BlocProvider(
        create: (context) => EventsBloc(
          eventRepository: RepositoryProvider.of<EventRepository>(context),
        ),
        child: ScreenUtilInit(
          designSize: const Size(360, 690),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context , child) {
            return MaterialApp(
              title: 'Event Management',
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
                useMaterial3: true,
              ),
              home: child,
            );
          },
          child: const HomePage(),
        ),
      ),
    );
  }
}
