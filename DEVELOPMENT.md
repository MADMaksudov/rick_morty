# Документация для разработчиков

## Архитектура приложения

Приложение следует паттерну **Provider** для управления состоянием и использует **чистую архитектуру** с разделением на слои.

### Структура слоев

```
┌─────────────────────────────────────┐
│         Presentation Layer          │
│  (Screens, Widgets, Providers)      │
├─────────────────────────────────────┤
│         Business Logic Layer        │
│         (Providers/State)           │
├─────────────────────────────────────┤
│           Data Layer                │
│    (Services, Models, Storage)      │
└─────────────────────────────────────┘
```

## Основные компоненты

### Models (Модели данных)

#### Character
Основная модель персонажа с поддержкой Hive для локального хранения.

```dart
@HiveType(typeId: 0)
class Character extends HiveObject {
  @HiveField(0) final int id;
  @HiveField(1) final String name;
  @HiveField(2) final String status;
  @HiveField(3) final String species;
  @HiveField(11) bool isFavorite;
  // ... другие поля
}
```

#### Location
Модель локации персонажа.

```dart
@HiveType(typeId: 1)
class Location {
  @HiveField(0) final String name;
  @HiveField(1) final String url;
}
```

### Services (Сервисы)

#### ApiService
Отвечает за взаимодействие с Rick and Morty API.

**Методы:**
- `getCharacters({int page})` - получение списка персонажей с пагинацией
- `getCharacterById(int id)` - получение персонажа по ID

#### LocalStorageService
Управляет локальным хранилищем (Hive).

**Методы кеширования:**
- `cacheCharacters(List<Character>)` - кеширование списка
- `getCachedCharacters()` - получение кешированных данных
- `getCachedCharacter(int id)` - получение персонажа из кеша

**Методы избранного:**
- `addToFavorites(int id)` - добавление в избранное
- `removeFromFavorites(int id)` - удаление из избранного
- `isFavorite(int id)` - проверка статуса избранного
- `getFavoriteCharacters()` - получение списка избранных

**Методы настроек:**
- `setDarkMode(bool)` - сохранение темы
- `getDarkMode()` - получение сохраненной темы

### Providers (Провайдеры состояния)

#### CharactersProvider
Управляет списком всех персонажей и пагинацией.

**Основные методы:**
- `loadCharacters({bool refresh})` - загрузка персонажей
- `refresh()` - обновление списка
- `updateCharacterFavoriteStatus(int id, bool isFavorite)` - обновление статуса

**Состояние:**
- `List<Character> characters` - список персонажей
- `bool isLoading` - флаг загрузки
- `bool hasMore` - есть ли еще данные для загрузки
- `String? error` - сообщение об ошибке

#### FavoritesProvider
Управляет избранными персонажами и их сортировкой.

**Методы:**
- `toggleFavorite(Character)` - переключение статуса избранного
- `setSortBy(SortBy)` - установка сортировки
- `loadFavorites()` - перезагрузка списка

**Сортировка:**
```dart
enum SortBy {
  name,    // по имени
  status,  // по статусу
  species, // по виду
}
```

#### ThemeProvider
Управляет темой приложения.

**Методы:**
- `toggleTheme()` - переключение темы
- `ThemeData get themeData` - получение текущей темы

## Потоки данных

### Загрузка персонажей

```
User Action → CharactersProvider → ApiService → Rick and Morty API
                    ↓
              LocalStorageService (cache)
                    ↓
              UI Update (notifyListeners)
```

### Работа с избранным

```
User clicks star → FavoritesProvider → LocalStorageService
                         ↓
                   CharactersProvider (update status)
                         ↓
                   UI Update (both screens)
```

## Оффлайн режим

Приложение работает в оффлайн режиме благодаря:

1. **Кеширование данных в Hive**
   - Все загруженные персонажи сохраняются локально
   - При отсутствии интернета данные загружаются из кеша

2. **Кеширование изображений**
   - `cached_network_image` автоматически кеширует изображения
   - Изображения доступны без интернета после первой загрузки

## Анимации

### Анимация избранного (character_card.dart)

```dart
AnimationController _animationController;
Animation<double> _scaleAnimation;

// При клике на звездочку
_animationController.forward().then((_) {
  _animationController.reverse();
});
```

### Hero анимация изображений

```dart
Hero(
  tag: 'character_${character.id}',
  child: CachedNetworkImage(...)
)
```

## Расширение функциональности

### Добавление нового экрана

1. Создайте файл в `lib/screens/`
2. Добавьте роут в `home_screen.dart` или создайте новую навигацию
3. Если нужен state, создайте новый Provider

### Добавление нового поля в Character

1. Обновите модель в `lib/models/character.dart`
2. Добавьте `@HiveField` с новым индексом
3. Запустите `dart run build_runner build --delete-conflicting-outputs`
4. Обновите UI компоненты

### Добавление нового провайдера

```dart
// 1. Создайте файл в lib/providers/
class MyProvider with ChangeNotifier {
  // state и методы
}

// 2. Добавьте в main.dart
MultiProvider(
  providers: [
    // ...
    ChangeNotifierProvider(create: (_) => MyProvider()),
  ],
  // ...
)
```

## Тестирование

### Unit тесты

```bash
flutter test
```

### Widget тесты

Создайте файлы в `test/` директории:

```dart
testWidgets('Character card displays correctly', (WidgetTester tester) async {
  // тест
});
```

## Производительность

### Оптимизации

1. **ListView.builder** - ленивая загрузка списков
2. **IndexedStack** - кеширование экранов в навигации
3. **const конструкторы** - оптимизация rebuilds
4. **Consumer виджеты** - локальные rebuilds только где нужно

### Пагинация

Загрузка начинается при достижении 80% скролла:

```dart
if (_scrollController.position.pixels >= 
    _scrollController.position.maxScrollExtent * 0.8) {
  // load more
}
```

## Отладка

### Просмотр Hive базы данных

```dart
// В main.dart или debug экране
final box = Hive.box<Character>('characters');
print('Cached characters: ${box.length}');
```

### Логирование API запросов

Добавьте в `api_service.dart`:

```dart
print('API Request: $url');
print('Response: ${response.statusCode}');
```

## Best Practices

1. **Всегда используйте const** для неизменяемых виджетов
2. **Разделяйте UI и логику** - используйте Provider
3. **Обрабатывайте ошибки** - показывайте понятные сообщения пользователю
4. **Кешируйте данные** - для оффлайн режима
5. **Используйте Keys** - для анимаций и оптимизации

## Полезные команды

```bash
# Горячая перезагрузка при разработке
r (в консоли Flutter)

# Полная перезагрузка
R (в консоли Flutter)

# Очистка и пересборка
flutter clean && flutter pub get

# Проверка производительности
flutter run --profile

# Сборка release версии
flutter build apk --release  # Android
flutter build ios --release  # iOS
```

## API Reference

Rick and Morty API endpoints:

- **GET /character** - список всех персонажей
- **GET /character/:id** - персонаж по ID
- **GET /character/?page=:page** - страница персонажей

Документация: https://rickandmortyapi.com/documentation/

## Лицензия

Проект создан в образовательных целях.

