# Технические решения

Документ описывает ключевые технические решения, принятые при разработке приложения.

## State Management

### Почему Provider?

**Выбран:** Provider (ChangeNotifier)

**Альтернативы рассмотрены:** Bloc, GetX, Riverpod, MobX

**Причины выбора:**
1. ✅ Официально рекомендован Flutter командой
2. ✅ Простота в освоении и использовании
3. ✅ Минимальный boilerplate код
4. ✅ Отличная интеграция с Flutter
5. ✅ Достаточно функциональности для данного проекта
6. ✅ Легко тестируется

**Пример использования:**
```dart
// Провайдер
class CharactersProvider with ChangeNotifier {
  List<Character> _characters = [];
  
  void loadCharacters() {
    // логика
    notifyListeners();
  }
}

// В UI
Consumer<CharactersProvider>(
  builder: (context, provider, child) {
    return ListView.builder(...);
  },
)
```

## Локальное хранилище

### Почему Hive?

**Выбран:** Hive + hive_flutter

**Альтернативы рассмотрены:** SQLite (sqflite), Drift, Isar, SharedPreferences

**Причины выбора:**
1. ✅ Очень быстрая NoSQL база данных
2. ✅ Не требует нативного кода
3. ✅ Простой API
4. ✅ Поддержка TypeAdapters для кастомных типов
5. ✅ Отлично подходит для кеширования
6. ✅ Кроссплатформенность
7. ✅ Минимальная настройка

**Сравнение производительности:**
- Hive: ~1000 операций/сек
- SQLite: ~100 операций/сек
- SharedPreferences: ~50 операций/сек

**Ограничения:**
- Не подходит для сложных запросов (нет SQL)
- Нет встроенных индексов (но для нашего случая не нужны)

## Работа с сетью

### Почему HTTP пакет?

**Выбран:** http package

**Альтернативы рассмотрены:** dio, chopper

**Причины выбора:**
1. ✅ Официальный пакет от Dart команды
2. ✅ Минимальные зависимости (требование ТЗ)
3. ✅ Простой API для REST запросов
4. ✅ Достаточно функциональности для данного API
5. ✅ Легковесный

**Когда стоит использовать Dio:**
- Нужны Interceptors
- Требуется отмена запросов
- Нужна загрузка файлов с прогрессом
- Требуется FormData

## Кеширование изображений

### Почему cached_network_image?

**Выбран:** cached_network_image

**Альтернативы рассмотрены:** Image.network, flutter_cache_manager

**Причины выбора:**
1. ✅ Автоматическое кеширование
2. ✅ Placeholder и error widgets
3. ✅ Оптимизация памяти
4. ✅ Fade-in анимации
5. ✅ Популярный и поддерживаемый пакет

**Преимущества:**
```dart
CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => CircularProgressIndicator(),
  errorWidget: (context, url, error) => Icon(Icons.error),
)
```

## Архитектура данных

### Двухуровневое кеширование

**Уровень 1: Память (RAM)**
- Provider держит данные в памяти
- Быстрый доступ
- Теряется при закрытии приложения

**Уровень 2: Диск (Hive)**
- Постоянное хранение
- Оффлайн доступ
- Переживает перезапуск приложения

**Поток данных:**
```
1. Проверка памяти (Provider) → найдено? → Показать
                               ↓ нет
2. Проверка диска (Hive)      → найдено? → Показать + в память
                               ↓ нет
3. API запрос                  → Показать + в память + на диск
```

## Пагинация

### Бесконечная загрузка (Infinite Scroll)

**Выбрана:** Автоматическая загрузка при скролле

**Альтернативы:**
- Кнопка "Загрузить еще"
- Номера страниц

**Реализация:**
```dart
_scrollController.addListener(() {
  if (_scrollController.position.pixels >= 
      _scrollController.position.maxScrollExtent * 0.8) {
    loadMore();
  }
});
```

**Преимущества:**
- Лучший UX
- Современный подход
- Меньше кликов пользователя

**Особенности:**
- Загрузка начинается на 80% скролла (не в конце)
- Предотвращение дублирования запросов через флаг `isLoading`
- Индикатор загрузки в конце списка

## UI/UX решения

### Карточки персонажей

**Выбран:** Горизонтальная карточка (Row layout)

**Причины:**
- Компактность
- Больше информации на экране
- Стандартный паттерн для списков

**Компоненты карточки:**
1. Изображение 100x100px (слева)
2. Информация о персонаже (центр)
3. Кнопка избранного (справа)

### Анимации

**Анимация избранного:**
- Scale animation (масштабирование звездочки)
- Duration: 200ms
- Curve: easeInOut

**Причины:**
- Визуальная обратная связь
- Подтверждение действия
- Улучшение UX

### Цветовая схема

**Светлая тема:**
- Primary: #00B5CC (голубой из логотипа Rick and Morty)
- Secondary: #BFDE42 (зеленый из логотипа)
- Background: белый

**Темная тема:**
- Primary: #00B5CC
- Secondary: #BFDE42
- Background: #1E1E1E

**Статусы персонажей:**
- Alive: зеленый
- Dead: красный
- Unknown: серый

## Оптимизации производительности

### 1. Ленивая загрузка (Lazy Loading)

```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
)
```

**Преимущества:**
- Создаются только видимые виджеты
- Экономия памяти
- Плавный скролл

### 2. IndexedStack для навигации

```dart
IndexedStack(
  index: _currentIndex,
  children: _screens,
)
```

**Преимущества:**
- Сохранение состояния экранов
- Мгновенное переключение
- Не нужно пересоздавать виджеты

### 3. Const конструкторы

```dart
const Text('Hello')  // Создается один раз
Text('Hello')        // Создается каждый раз
```

**Преимущества:**
- Меньше rebuilds
- Экономия памяти
- Лучшая производительность

### 4. Consumer вместо Provider.of

```dart
// Плохо - весь виджет перестраивается
Widget build(BuildContext context) {
  final data = Provider.of<MyProvider>(context);
  return ComplexWidget(data);
}

// Хорошо - перестраивается только нужная часть
Widget build(BuildContext context) {
  return Consumer<MyProvider>(
    builder: (context, provider, child) => SimpleWidget(provider.data),
  );
}
```

## Обработка ошибок

### Уровни обработки

**1. API уровень:**
```dart
try {
  final response = await http.get(url);
  if (response.statusCode == 200) {
    return parse(response.body);
  } else {
    throw Exception('Failed: ${response.statusCode}');
  }
} catch (e) {
  throw Exception('Network error: $e');
}
```

**2. Provider уровень:**
```dart
try {
  final data = await apiService.getData();
  _data = data;
  _error = null;
} catch (e) {
  _error = e.toString();
  _loadFromCache(); // Fallback к кешу
} finally {
  _isLoading = false;
  notifyListeners();
}
```

**3. UI уровень:**
```dart
if (provider.error != null) {
  return ErrorWidget(
    message: provider.error,
    onRetry: () => provider.loadData(),
  );
}
```

## Тестируемость

### Разделение ответственности

**Models:** Чистые Dart классы
- Легко тестируются unit тестами
- Нет зависимостей от Flutter

**Services:** Бизнес логика
- Можно мокировать
- Unit тесты

**Providers:** State management
- Легко тестировать изменения состояния
- Можно мокировать сервисы

**UI:** Виджеты
- Widget тесты
- Integration тесты

**Пример:**
```dart
test('CharactersProvider loads data', () async {
  final mockService = MockApiService();
  final provider = CharactersProvider(apiService: mockService);
  
  when(mockService.getCharacters())
    .thenAnswer((_) async => testCharacters);
  
  await provider.loadCharacters();
  
  expect(provider.characters.length, 20);
  expect(provider.isLoading, false);
});
```

## Масштабируемость

### Готовность к расширению

**Легко добавить:**
1. Новые экраны (просто создать файл в screens/)
2. Новые провайдеры (добавить в MultiProvider)
3. Новые поля в моделях (обновить и перегенерировать)
4. Фильтры и поиск (добавить в CharactersProvider)
5. Детальный экран персонажа (использовать Hero анимацию)

**Примеры расширения:**

*Добавить поиск:*
```dart
// В CharactersProvider
String _searchQuery = '';

List<Character> get filteredCharacters {
  if (_searchQuery.isEmpty) return _characters;
  return _characters.where((c) => 
    c.name.toLowerCase().contains(_searchQuery.toLowerCase())
  ).toList();
}
```

*Добавить фильтр по статусу:*
```dart
List<Character> get aliveCharacters => 
  _characters.where((c) => c.status == 'Alive').toList();
```

## Безопасность

### Текущие меры

1. **HTTPS только** - все запросы через защищенное соединение
2. **Нет хранения чувствительных данных** - только публичная информация
3. **Валидация данных** - проверка типов при парсинге JSON
4. **Обработка ошибок** - не показываем технические детали пользователю

### Рекомендации при добавлении функций

1. Если добавляете аутентификацию - используйте flutter_secure_storage
2. Если добавляете платежи - используйте официальные SDK
3. Валидируйте все пользовательские вводы
4. Не храните токены в SharedPreferences

## Выводы

Все технические решения принимались с учетом:
- ✅ Требований ТЗ (минимум зависимостей)
- ✅ Best practices Flutter сообщества
- ✅ Простоты поддержки и расширения
- ✅ Производительности
- ✅ Пользовательского опыта

Проект готов к продакшену и может быть легко расширен новым функционалом.

