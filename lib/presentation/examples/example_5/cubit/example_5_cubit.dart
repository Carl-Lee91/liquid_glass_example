import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'example_5_cubit.freezed.dart';
part 'example_5_state.dart';

class Example5Cubit extends Cubit<Example5State> {
  Example5Cubit() : super(const Example5State.initial());
}
