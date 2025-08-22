import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsState extends Equatable {
  final ThemeMode themeMode; // system/light/dark
  final Locale? locale;      // null = ตามระบบ
  const SettingsState({this.themeMode = ThemeMode.system, this.locale});

  SettingsState copyWith({ThemeMode? themeMode, Locale? locale}) =>
      SettingsState(themeMode: themeMode ?? this.themeMode, locale: locale);

  @override
  List<Object?> get props => [themeMode, locale];
}

class SettingsCubit extends Cubit<SettingsState> {
  final SharedPreferences _prefs;
  static const _kTheme = 'settings.theme';   // system|light|dark
  static const _kLocale = 'settings.locale'; // ''|en|th

  SettingsCubit(this._prefs) : super(const SettingsState()) {
    _load();
  }

  void _load() {
    final t = _prefs.getString(_kTheme) ?? 'system';
    final l = _prefs.getString(_kLocale) ?? '';
    emit(SettingsState(
      themeMode: switch (t) {
        'light' => ThemeMode.light,
        'dark'  => ThemeMode.dark,
        _       => ThemeMode.system
      },
      locale: l.isEmpty ? null : Locale(l),
    ));
  }

  Future<void> setThemeMode(ThemeMode m) async {
    await _prefs.setString(_kTheme, switch (m) {
      ThemeMode.light => 'light',
      ThemeMode.dark  => 'dark',
      _               => 'system'
    });
    emit(state.copyWith(themeMode: m));
  }

  Future<void> setLocale(Locale? locale) async {
    await _prefs.setString(_kLocale, locale?.languageCode ?? '');
    emit(state.copyWith(locale: locale));
  }
}