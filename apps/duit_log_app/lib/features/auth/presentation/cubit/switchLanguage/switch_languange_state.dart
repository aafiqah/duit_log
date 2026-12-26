part of 'switch_languange_cubit.dart';

@freezed
abstract class SwitchLanguageState with _$SwitchLanguageState {
  const factory SwitchLanguageState({@LocaleConverter() required Locale locale}) = _SwitchLanguangeState;

  factory SwitchLanguageState.initial() => SwitchLanguageState(locale: Locale('ms'));

}