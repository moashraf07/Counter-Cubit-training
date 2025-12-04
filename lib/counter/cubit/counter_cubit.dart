import 'package:counter_app/counter/cubit/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState>{
  CounterCubit(): super(CounterLoaded(0));
  int currentValue = 0;

  void incrementCounter() {
    emit(CounterLoading());
   try{
    currentValue++;
    emit(CounterLoaded(currentValue));
   }catch(e){
    emit(CounterError(e.toString()));
   }

  }

  void decrementCounter(){
    emit(CounterLoading());
    try{
      currentValue--;
      emit(CounterLoaded(currentValue));
    }catch(e){
      emit(CounterError(e.toString()));
    }
  }
  
}