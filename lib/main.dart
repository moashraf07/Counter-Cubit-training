import 'package:counter_app/counter/counter_screen.dart';
import 'package:counter_app/counter/cubit/counter_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=>CounterCubit(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScreen(),
    ) ,
    );
  }
}

