import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_weather/features/data/datasource/weather_remote.dart';
import 'package:flutter_weather/features/data/repository/WeatherRepositoryImpl.dart';
import 'package:flutter_weather/features/domain/repository/repo.dart';
import 'package:flutter_weather/features/presentation/bloc/weatherbloc.dart';
import 'package:flutter_weather/features/presentation/pages/weather_page.dart';

void main() {
  final repository = WeatherRepositoryImpl(WeatherRemoteDataSource());
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final WeatherRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      title: 'Weather App',
      home: BlocProvider(
        create: (_) => WeatherBloc(repository),
        child: const WeatherPage(),
      ),
    );
  }
}