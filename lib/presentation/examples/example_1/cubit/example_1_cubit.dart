import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_1_cubit.freezed.dart';
part 'example_1_state.dart';

class Example1Cubit extends Cubit<Example1State> {
  Example1Cubit() : super(const Example1State.initial());
}
