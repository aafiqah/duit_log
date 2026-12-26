import 'dart:ui';
import 'package:core/index.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'switch_languange_cubit.freezed.dart';
part 'switch_languange_state.dart';

class SwitchLanguageCubit extends Cubit<SwitchLanguageState> {
  SwitchLanguageCubit() : super(SwitchLanguageState.initial());

  void switchLanguage(Locale locale) {
    emit(state.copyWith(locale: locale));
  }
}