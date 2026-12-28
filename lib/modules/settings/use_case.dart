import 'package:trip_planner/entities/settings.dart';
import 'package:trip_planner/modules/settings/spec.dart';

/// Creates the [SettingsUseCase] backed by [repository].
SettingsUseCase newSettingsUseCase(SettingsRepository repository) {
  return _SettingsUseCase(repository);
}

class _SettingsUseCase implements SettingsUseCase {
  const _SettingsUseCase(this._repository);

  final SettingsRepository _repository;

  @override
  Future<Language?> getLanguage() async {
    return await _repository.getLanguage();
  }

  @override
  Future<void> updateLanguage(Language language) async {
    await _repository.updateLanguage(language);
  }

  @override
  Future<ThemePreference> getTheme() async {
    return await _repository.getTheme();
  }

  @override
  Future<void> updateTheme(ThemePreference theme) async {
    await _repository.updateTheme(theme);
  }
}
