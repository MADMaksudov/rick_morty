# Rick and Morty Characters App

Мобильное приложение на Flutter для просмотра персонажей из мультсериала "Рик и Морти" с использованием [Rick and Morty API](https://rickandmortyapi.com/).

## 📱 Описание

Приложение позволяет:
- Просматривать список всех персонажей с пагинацией
- Добавлять персонажей в избранное
- Сортировать избранных персонажей по имени, статусу или виду
- Работать в оффлайн режиме благодаря кешированию данных
- Переключать между светлой и темной темами

## ✨ Основные функции

### Главный экран (Список персонажей)
- Отображение карточек персонажей с:
  - Изображением
  - Именем
  - Статусом (Alive/Dead/Unknown)
  - Видом (Species)
  - Полом
  - Последней локацией
- Автоматическая подгрузка при скролле (пагинация)
- Pull-to-refresh для обновления данных
- Кнопка добавления в избранное с анимацией

### Экран "Избранное"
- Список избранных персонажей
- Сортировка по:
  - Имени (алфавитный порядок)
  - Статусу
  - Виду
- Удаление из избранного

### Дополнительные возможности
- **Темная тема**: Переключение между светлой и темной темами
- **Анимации**: Плавная анимация при добавлении/удалении из избранного
- **Оффлайн режим**: Все загруженные данные кешируются локально
- **Навигация**: Удобный BottomNavigationBar для переключения между экранами

## 🛠 Технологии

### State Management
- **Provider** - для управления состоянием приложения

### Работа с сетью
- **http** - для REST API запросов к Rick and Morty API

### Локальное хранилище
- **Hive** - NoSQL база данных для кеширования персонажей и хранения избранного
- **Hive Flutter** - адаптер для Flutter

### Кеширование изображений
- **cached_network_image** - для кеширования и оптимизации загрузки изображений

### Дополнительные пакеты
- **path_provider** - для получения путей к директориям хранилища

## 📋 Требования

- Flutter SDK: ^3.9.2
- Dart SDK: ^3.9.2

## 🚀 Установка и запуск

### 1. Клонирование репозитория

```bash
git clone <repository-url>
cd test_app
```

### 2. Установка зависимостей

```bash
flutter pub get
```

### 3. Генерация Hive адаптеров

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Запуск приложения

```bash
flutter run
```

Для запуска на конкретном устройстве:

```bash
# Android
flutter run -d android

# iOS
flutter run -d ios

# Web
flutter run -d chrome
```

## 📦 Зависимости

### Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  provider: ^6.1.2          # State Management
  http: ^1.2.1              # Network requests
  hive: ^2.2.3              # Local database
  hive_flutter: ^1.1.0      # Hive Flutter adapter
  cached_network_image: ^3.3.1  # Image caching
  path_provider: ^2.1.3     # Path utilities
```

### Dev Dependencies
```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
  hive_generator: ^2.0.1    # Code generation
  build_runner: ^2.4.9      # Build system
```

## 📁 Структура проекта

```
lib/
├── main.dart                      # Точка входа приложения
├── models/                        # Модели данных
│   ├── character.dart             # Модель персонажа
│   ├── character.g.dart           # Сгенерированный Hive адаптер
│   └── api_response.dart          # Модель ответа API
├── providers/                     # State management
│   ├── characters_provider.dart   # Провайдер списка персонажей
│   ├── favorites_provider.dart    # Провайдер избранного
│   └── theme_provider.dart        # Провайдер темы
├── services/                      # Сервисы
│   ├── api_service.dart           # API клиент
│   └── local_storage_service.dart # Локальное хранилище
├── screens/                       # Экраны
│   ├── home_screen.dart           # Главный экран с навигацией
│   ├── characters_screen.dart     # Экран списка персонажей
│   └── favorites_screen.dart      # Экран избранного
└── widgets/                       # Переиспользуемые виджеты
    └── character_card.dart        # Карточка персонажа
```

## 🎨 Особенности реализации

### Кеширование
Приложение использует двухуровневое кеширование:
1. **Hive** - для хранения данных персонажей и избранного
2. **cached_network_image** - для кеширования изображений

Это позволяет приложению работать полностью оффлайн после первой загрузки данных.

### Пагинация
Реализована "бесконечная" пагинация - новые персонажи загружаются автоматически при достижении 80% от конца списка.

### Анимации
- Анимация звездочки при добавлении в избранное (scale animation)
- Hero-анимация для изображений персонажей
- Плавные переходы между экранами

### Темная тема
Приложение поддерживает светлую и темную темы с сохранением выбора пользователя в локальном хранилище.

## 🔧 Команды для разработки

### Обновление зависимостей
```bash
flutter pub upgrade
```

### Проверка кода
```bash
flutter analyze
```

### Форматирование кода
```bash
dart format .
```

### Очистка проекта
```bash
flutter clean
```

### Пересборка Hive адаптеров
```bash
dart run build_runner build --delete-conflicting-outputs
```

## 🌐 API

Приложение использует [Rick and Morty API](https://rickandmortyapi.com/):
- Endpoint: `https://rickandmortyapi.com/api/character/`
- Документация: https://rickandmortyapi.com/documentation/

## 📱 Поддерживаемые платформы

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 👨‍💻 Автор

Тестовое задание для демонстрации навыков разработки на Flutter

## 📚 Полная документация

Проект включает исчерпывающую документацию:

- 📖 **[INDEX.md](INDEX.md)** - навигация по всей документации
- ⚡ **[QUICKSTART.md](QUICKSTART.md)** - быстрый старт за 5 минут
- 🛠 **[DEVELOPMENT.md](DEVELOPMENT.md)** - для разработчиков
- 💡 **[TECHNICAL_DECISIONS.md](TECHNICAL_DECISIONS.md)** - технические решения
- 📱 **[PLATFORMS.md](PLATFORMS.md)** - запуск на всех платформах
- 🧪 **[TESTING_GUIDE.md](TESTING_GUIDE.md)** - руководство по тестированию
- 🔗 **[GITHUB_SETUP.md](GITHUB_SETUP.md)** - публикация на GitHub
- 📊 **[PROJECT_SUMMARY.md](PROJECT_SUMMARY.md)** - резюме проекта
- 📝 **[CHANGELOG.md](CHANGELOG.md)** - история изменений
- 🔮 **[FUTURE.md](FUTURE.md)** - планы на будущее
- 🎬 **[PRESENTATION.md](PRESENTATION.md)** - презентация проекта

## 📄 Лицензия

Проект создан в учебных целях. MIT License.
