import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_6_cubit.freezed.dart';
part 'example_6_state.dart';

class Example6Cubit extends Cubit<Example6State> {
  Example6Cubit() : super(const Example6State.initial());
}
