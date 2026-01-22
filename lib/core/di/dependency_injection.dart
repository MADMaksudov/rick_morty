import 'package:get_it/get_it.dart';
import '../../services/api_service.dart';
import '../../services/api_service_interface.dart';
import '../../services/local_storage_service.dart';
import '../../services/local_storage_service_interface.dart';
import '../../repositories/characters_repository.dart';
import '../../repositories/favorites_repository.dart';
import '../../bloc/characters/characters_bloc.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../bloc/theme/theme_bloc.dart';

final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  getIt.registerLazySingleton<IApiService>(
    () => ApiService(),
  );

  getIt.registerLazySingleton<ILocalStorageService>(
    () => LocalStorageService(),
  );

  getIt.registerLazySingleton<ICharactersRepository>(
    () => CharactersRepository(
      apiService: getIt<IApiService>(),
      storageService: getIt<ILocalStorageService>(),
    ),
  );

  getIt.registerLazySingleton<IFavoritesRepository>(
    () => FavoritesRepository(
      storageService: getIt<ILocalStorageService>(),
    ),
  );

  getIt.registerFactory(
    () => CharactersBloc(
      repository: getIt<ICharactersRepository>(),
    ),
  );

  getIt.registerFactory(
    () => FavoritesBloc(
      repository: getIt<IFavoritesRepository>(),
    ),
  );

  getIt.registerFactory(
    () => ThemeBloc(
      storageService: getIt<ILocalStorageService>(),
    ),
  );
}
