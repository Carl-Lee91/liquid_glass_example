import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_3_cubit.freezed.dart';
part 'example_3_state.dart';

class Example3Cubit extends Cubit<Example3State> {
  Example3Cubit() : super(const Example3State.initial());
}
