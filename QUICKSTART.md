# 🚀 Быстрый старт

Начните работу с приложением за 5 минут!

## ⚡ Быстрая установка

```bash
# 1. Клонируйте репозиторий
git clone <repository-url>
cd test_app

# 2. Установите зависимости
flutter pub get

# 3. Сгенерируйте Hive адаптеры
dart run build_runner build --delete-conflicting-outputs

# 4. Запустите приложение
flutter run
```

Готово! 🎉

---

## 📋 Требования

- Flutter SDK ^3.9.2
- Dart SDK ^3.9.2
- Android Studio / Xcode / VS Code
- Интернет соединение (для первой загрузки)

---

## 🎯 Основные команды

```bash
# Запуск на конкретном устройстве
flutter run -d chrome          # Web
flutter run -d android         # Android
flutter run -d ios             # iOS

# Сборка production версии
flutter build apk --release    # Android APK
flutter build web --release    # Web

# Проверка кода
flutter analyze                # Линтинг
flutter test                   # Тесты
```

---

## 📱 Быстрый тест функций

После запуска приложения:

1. **Главный экран:**
   - Увидите список персонажей Rick and Morty
   - Прокрутите вниз - загрузятся новые персонажи (пагинация)
   - Потяните вниз для обновления (pull-to-refresh)

2. **Добавить в избранное:**
   - Нажмите на звездочку на любой карточке
   - Звездочка заполнится и анимируется
   - Персонаж добавлен в избранное

3. **Экран избранного:**
   - Переключитесь на вкладку "Favorites" внизу
   - Увидите избранных персонажей
   - Попробуйте сортировку (Name, Status, Species)

4. **Темная тема:**
   - Нажмите на иконку луны/солнца в AppBar
   - Тема переключится
   - Выбор сохранится при перезапуске

5. **Оффлайн режим:**
   - Отключите интернет
   - Перезапустите приложение
   - Данные загрузятся из кеша

---

## 🗂️ Структура проекта

```
lib/
├── main.dart                 # Запуск приложения
├── models/                   # Модели данных
├── providers/                # State (Provider)
├── services/                 # API + Storage
├── screens/                  # Экраны
└── widgets/                  # Переиспользуемые виджеты
```

---

## 🐛 Решение проблем

### Ошибка: "Gradle build failed"

```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### Ошибка: "character.g.dart not found"

```bash
dart run build_runner build --delete-conflicting-outputs
```

### Ошибка: "Unable to load asset"

```bash
flutter clean
flutter pub get
flutter run
```

---

## 📚 Документация

- [README.md](README.md) - Полная документация
- [DEVELOPMENT.md](DEVELOPMENT.md) - Для разработчиков
- [TECHNICAL_DECISIONS.md](TECHNICAL_DECISIONS.md) - Технические решения
- [PLATFORMS.md](PLATFORMS.md) - Запуск на платформах
- [FUTURE.md](FUTURE.md) - Планы развития

---

## 🎓 Изучение кода

**Начните с этих файлов:**

1. `lib/main.dart` - точка входа
2. `lib/models/character.dart` - модель персонажа
3. `lib/services/api_service.dart` - работа с API
4. `lib/providers/characters_provider.dart` - state management
5. `lib/screens/characters_screen.dart` - главный экран

---

## 💡 Полезные советы

### Hot Reload

При разработке используйте:
- `r` - hot reload (быстрое обновление)
- `R` - hot restart (полная перезагрузка)

### Отладка

```dart
// Добавьте в код для отладки
print('Debug: $_someVariable');
debugPrint('Debug: $_someVariable');
```

### Flutter DevTools

```bash
flutter run
# Откройте URL из консоли в браузере
# Получите доступ к Inspector, Performance, Network
```

---

## 🚀 Следующие шаги

После изучения основ:

1. Прочитайте [DEVELOPMENT.md](DEVELOPMENT.md)
2. Изучите архитектуру в [TECHNICAL_DECISIONS.md](TECHNICAL_DECISIONS.md)
3. Посмотрите планы в [FUTURE.md](FUTURE.md)
4. Попробуйте добавить новую функцию

---

## ❓ Нужна помощь?

- Проверьте документацию выше
- Запустите `flutter doctor` для диагностики
- Прочитайте комментарии в коде
- Проверьте issues на GitHub (если репозиторий публичный)

---

## 🎉 Успехов в разработке!

Приложение готово к использованию и расширению.
Создавайте, экспериментируйте, улучшайте!

**Happy coding!** 🚀

