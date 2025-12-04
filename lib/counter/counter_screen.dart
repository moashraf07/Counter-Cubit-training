
import 'package:counter_app/counter/cubit/counter_cubit.dart';
import 'package:counter_app/counter/cubit/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Counter Cubit Example'),
        backgroundColor: Colors.white,
      ),
       body: BlocBuilder<CounterCubit,CounterState>(
        builder: (context,state){

          if(state is CounterLoading){
            return const Center(child: CircularProgressIndicator(
              backgroundColor: Colors.red,
              strokeWidth: 10,
              semanticsLabel:'Loading' ,
            ),);
          }else if(state is CounterLoaded){
            return Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(icon:Icon(Icons.plus_one_outlined),
                  onPressed: (){
                    BlocProvider.of<CounterCubit>(context).incrementCounter();
                  },
                  ),
                  SizedBox(width: 20,),
                  Text('${state.counterValue}',style: TextStyle(fontSize: 30),),
                  SizedBox(width: 20,),
                   IconButton(icon:Icon(Icons.exposure_minus_1_outlined),
                  onPressed: (){
                    BlocProvider.of<CounterCubit>(context).decrementCounter();
                  },
                  )
                ],
              ),
            );
          }else if(state is CounterError){
            return Center(child: Text('Error: ${state.message}'),);
          }else{
            return Center(child: Text('Press Button to start Counting'),);
          }
           
        },
       )
    );
  }
}