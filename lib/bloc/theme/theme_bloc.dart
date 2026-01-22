import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/local_storage_service_interface.dart';
import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ILocalStorageService _storageService;

  ThemeBloc({
    required ILocalStorageService storageService,
  })  : _storageService = storageService,
        super(ThemeState(isDarkMode: storageService.getDarkMode())) {
    on<LoadTheme>(_onLoadTheme);
    on<ToggleTheme>(_onToggleTheme);

    add(const LoadTheme());
  }

  void _onLoadTheme(
    LoadTheme event,
    Emitter<ThemeState> emit,
  ) {
    final isDarkMode = _storageService.getDarkMode();
    emit(ThemeState(isDarkMode: isDarkMode));
  }

  Future<void> _onToggleTheme(
    ToggleTheme event,
    Emitter<ThemeState> emit,
  ) async {
    final newDarkMode = !state.isDarkMode;
    await _storageService.setDarkMode(newDarkMode);
    emit(state.copyWith(isDarkMode: newDarkMode));
  }
}
