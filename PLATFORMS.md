# Запуск на различных платформах

Руководство по запуску приложения на всех поддерживаемых платформах.

## 📱 Android

### Требования
- Android SDK (API level 21 или выше)
- Android Studio или Android Command Line Tools

### Запуск на эмуляторе

```bash
# 1. Запустите эмулятор из Android Studio
# или через командную строку:
emulator -avd <avd_name>

# 2. Проверьте подключенные устройства
flutter devices

# 3. Запустите приложение
flutter run
```

### Запуск на физическом устройстве

```bash
# 1. Включите "Режим разработчика" на устройстве
# 2. Включите "Отладка по USB"
# 3. Подключите устройство к компьютеру
# 4. Проверьте подключение
adb devices

# 5. Запустите приложение
flutter run
```

### Сборка APK

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# Split APK по архитектурам (меньше размер)
flutter build apk --split-per-abi

# Файлы будут в: build/app/outputs/flutter-apk/
```

### Сборка App Bundle (для Google Play)

```bash
flutter build appbundle --release

# Файл будет в: build/app/outputs/bundle/release/
```

---

## 🍎 iOS

### Требования
- macOS
- Xcode 14.0 или выше
- CocoaPods
- Apple Developer Account (для физического устройства)

### Первоначальная настройка

```bash
cd ios
pod install
cd ..
```

### Запуск на симуляторе

```bash
# Открыть список симуляторов
open -a Simulator

# Запустить приложение
flutter run
```

### Запуск на физическом устройстве

1. Откройте `ios/Runner.xcworkspace` в Xcode
2. Выберите ваше устройство
3. Настройте Signing & Capabilities
4. Запустите через Xcode или:

```bash
flutter run -d <device_id>
```

### Сборка IPA

```bash
flutter build ios --release

# Или через Xcode:
# Product -> Archive -> Distribute App
```

---

## 🌐 Web

### Требования
- Chrome, Firefox, Safari или Edge

### Запуск в режиме разработки

```bash
# Запуск с автообновлением
flutter run -d chrome

# Или в другом браузере
flutter run -d edge
flutter run -d firefox
```

### Сборка для продакшена

```bash
flutter build web --release

# Файлы будут в: build/web/
```

### Деплой

**GitHub Pages:**
```bash
# Скопируйте содержимое build/web/ в gh-pages branch
```

**Firebase Hosting:**
```bash
firebase init hosting
firebase deploy
```

**Netlify:**
```bash
# Перетащите папку build/web/ на Netlify
# Или подключите GitHub репозиторий
```

---

## 🪟 Windows

### Требования
- Windows 10/11
- Visual Studio 2022 с Desktop development with C++

### Запуск

```bash
flutter run -d windows
```

### Сборка

```bash
flutter build windows --release

# Файлы будут в: build/windows/x64/runner/Release/
```

### Создание инсталлятора

Используйте [Inno Setup](https://jrsoftware.org/isinfo.php) или [MSIX packaging](https://pub.dev/packages/msix).

---

## 🍏 macOS

### Требования
- macOS 10.14 или выше
- Xcode

### Запуск

```bash
flutter run -d macos
```

### Сборка

```bash
flutter build macos --release

# Файлы будут в: build/macos/Build/Products/Release/
```

---

## 🐧 Linux

### Требования
- Linux (Ubuntu 20.04+ рекомендуется)
- Необходимые библиотеки:

```bash
sudo apt-get update
sudo apt-get install clang cmake ninja-build pkg-config libgtk-3-dev
```

### Запуск

```bash
flutter run -d linux
```

### Сборка

```bash
flutter build linux --release

# Файлы будут в: build/linux/x64/release/bundle/
```

---

## 🔧 Полезные команды

### Проверка доступных устройств

```bash
flutter devices
```

### Запуск на конкретном устройстве

```bash
flutter run -d <device_id>
```

### Режим release

```bash
flutter run --release
```

### Режим profile (для профилирования)

```bash
flutter run --profile
```

### Очистка проекта

```bash
flutter clean
flutter pub get
```

---

## 🎯 Рекомендации по платформам

### Для разработки
- **Быстрое тестирование:** Web (Chrome) - мгновенный hot reload
- **Тестирование UI:** Android эмулятор или iOS симулятор
- **Тестирование производительности:** Физическое устройство в режиме --profile

### Для демонстрации
- **Web:** Самый простой способ показать проект
- **Android:** Широкая доступность устройств
- **iOS:** Для презентации на Apple устройствах

### Для продакшена
- **Mobile:** Android (APK/AAB) и iOS (IPA)
- **Web:** Для доступности без установки
- **Desktop:** Для специфичных случаев использования

---

## 📊 Размеры сборок (примерные)

| Платформа | Debug | Release |
|-----------|-------|---------|
| Android APK | ~50 MB | ~15 MB |
| Android AAB | - | ~12 MB |
| iOS IPA | ~80 MB | ~20 MB |
| Web | - | ~2 MB (gzip) |
| Windows | ~40 MB | ~15 MB |
| macOS | ~35 MB | ~12 MB |
| Linux | ~30 MB | ~10 MB |

---

## 🐛 Решение проблем

### Android

**Проблема:** Gradle build failed
```bash
# Решение
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

**Проблема:** SDK не найден
```bash
# Проверьте путь к SDK
flutter doctor -v
```

### iOS

**Проблема:** Pod install failed
```bash
cd ios
rm -rf Pods Podfile.lock
pod install --repo-update
cd ..
```

**Проблема:** Signing error
- Настройте Bundle Identifier в Xcode
- Выберите правильный Team

### Web

**Проблема:** CORS ошибка при работе с API
- API Rick and Morty поддерживает CORS, проблем быть не должно
- Если возникают - используйте Chrome с флагом `--disable-web-security` (только для разработки!)

### Desktop

**Проблема:** Missing dependencies (Linux)
```bash
sudo apt-get install -y clang cmake ninja-build pkg-config libgtk-3-dev
```

---

## 🚀 Быстрый старт для разработчика

**Рекомендуемый workflow:**

1. **Разработка на Web:**
```bash
flutter run -d chrome
# Быстрый hot reload, легко инспектировать
```

2. **Тестирование на Mobile:**
```bash
flutter run  # автоматически выберет доступное устройство
```

3. **Финальное тестирование:**
```bash
flutter run --release -d android
flutter run --release -d ios
```

4. **Сборка для продакшена:**
```bash
flutter build apk --release --split-per-abi
flutter build appbundle --release
flutter build ios --release
flutter build web --release
```

---

## 📝 Заметки

- **Hot Reload** (r) - доступен в debug режиме на всех платформах
- **Hot Restart** (R) - полная перезагрузка приложения
- **Profile режим** - для анализа производительности
- **Release режим** - финальная версия с оптимизациями

Удачной разработки! 🎉

