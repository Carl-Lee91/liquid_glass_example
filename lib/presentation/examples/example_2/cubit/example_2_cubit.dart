import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_2_cubit.freezed.dart';
part 'example_2_state.dart';

class Example2Cubit extends Cubit<Example2State> {
  Example2Cubit() : super(const Example2State.initial());
}
