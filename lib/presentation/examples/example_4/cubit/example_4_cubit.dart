import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_4_cubit.freezed.dart';
part 'example_4_state.dart';

class Example4Cubit extends Cubit<Example4State> {
  Example4Cubit() : super(const Example4State.initial());
}
