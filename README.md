# TestApp

iOS приложение для работы с подарками, разработанное на SwiftUI с использованием Firebase для аутентификации.

## 📋 Требования

- iOS 15.0+
- Xcode 15.0+
- Swift 5.9+
- Firebase проект с настроенной аутентификацией

## 🚀 Инструкция по запуску

### 1. Клонирование проекта

```bash
git clone <repository-url>
cd TestApp
```

### 2. Установка зависимостей

Проект использует Swift Package Manager. Зависимости устанавливаются автоматически при открытии проекта в Xcode.

### 3. Настройка Firebase

1. Создайте проект в [Firebase Console](https://console.firebase.google.com/)
2. Добавьте iOS приложение с Bundle ID из вашего проекта
3. Скачайте `GoogleService-Info.plist` и поместите его в папку `Resources/`
4. Включите аутентификацию в Firebase Console:
   - Authentication > Sign-in method
   - Включите Google и Apple Sign-In

### 4. Настройка Google Sign-In

1. В Firebase Console перейдите в Project Settings > General
2. Скопируйте iOS URL scheme из GoogleService-Info.plist
3. Добавьте URL scheme в Info.plist вашего проекта

### 5. Настройка Apple Sign-In

1. В Apple Developer Console включите Sign in with Apple для вашего App ID
2. В Firebase Console включите Apple как провайдера аутентификации
3. Добавьте Team ID и Key ID из Apple Developer Account

### 6. Сборка и запуск

```bash
# Открыть проект в Xcode
open TestApp.xcodeproj

# Или через командную строку
xcodebuild -project TestApp.xcodeproj -scheme TestApp -destination 'platform=iOS Simulator,name=iPhone 15 Pro' build
```

## 🔥 Firebase конфигурация

### Структура Firebase проекта

```
Firebase Project
├── Authentication
│   ├── Google Provider
│   ├── Apple Provider
│   └── Users Collection
├── Firestore (опционально)
└── Analytics
```

### Необходимые Firebase сервисы

**Firebase Authentication**
- Google Sign-In
- Apple Sign-In
- Управление пользователями

### Настройка GoogleService-Info.plist

Файл должен содержать следующие ключи:
- `CLIENT_ID` - для Google Sign-In
- `REVERSED_CLIENT_ID` - для URL schemes
- `API_KEY` - для Firebase API
- `PROJECT_ID` - идентификатор Firebase проекта
- `BUNDLE_ID` - Bundle ID приложения

### Пример конфигурации Info.plist

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLName</key>
        <string>REVERSED_CLIENT_ID</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>YOUR_REVERSED_CLIENT_ID</string>
        </array>
    </dict>
</array>
```

## 🏗 Архитектура проекта

### Структура папок

```
TestApp/
├── TestApp.swift              # Главная точка входа SwiftUI App
├── AppDelegate.swift          # Firebase конфигурация
├── ContentView.swift          # Основной контейнер UI
├── DesignSystem/              # Система дизайна
│   └── Font+.swift           # Расширения для шрифтов
├── Flows/                     # Основные потоки приложения
│   ├── SignInFlow/           # Поток аутентификации
│   │   ├── SignInView.swift  # UI экрана входа
│   │   ├── SignInViewModel.swift # Бизнес-логика аутентификации
│   │   └── Components/       # Компоненты UI
│   └── GiftsFlow/           # Поток подарков
│       ├── GiftsView.swift  # UI каталога подарков
│       └── Components/      # Переиспользуемые компоненты
├── Resources/               # Ресурсы приложения
│   ├── GoogleService-Info.plist
│   ├── Info.plist
│   ├── Assets.xcassets/    # Изображения и цвета
│   └── Fonts/              # Кастомные шрифты
└── Utilities/              # Вспомогательные утилиты
    └── RandomNonceGenerator.swift
```

### Паттерны архитектуры

#### 1. **MVVM (Model-View-ViewModel)**
- Используется для разделения бизнес-логики и UI
- `@Observable` макрос для реактивности (iOS 17+)
- Пример: `SignInViewModel` управляет состоянием аутентификации

#### 2. **Flow-Based Architecture**
- Логическое разделение по функциональным потокам
- Каждый Flow содержит View, ViewModel и Components
- Упрощает навигацию и поддержку кода

#### 3. **Component-Based UI**
- Переиспользуемые UI компоненты
- Следование принципам Single Responsibility
- Примеры: `CategoryButton`, `VendorButton`

#### 4. **Design System**
- Централизованная система дизайна
- Единообразие UI элементов
- Кастомные цвета и шрифты в Assets.xcassets

### Особенности реализации

#### Аутентификация
- **Apple Sign-In**: Использует AuthenticationServices framework
- **Google Sign-In**: Интеграция через Firebase Auth
- **Безопасность**: Генерация криптографически стойких nonce для Apple Sign-In

#### Состояние приложения
- `@Observable` для управления состоянием ViewModels
- SwiftUI binding для реактивного UI
- UserDefaults для персистентного хранения

## 📝 Дополнительные заметки

- Проект использует современные возможности SwiftUI и iOS 17+
- Архитектура спроектирована для масштабируемости
- Готов для расширения новым функционалом
- Следует лучшим практикам iOS разработки
