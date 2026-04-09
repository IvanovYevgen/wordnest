# Дизайн-система Fit Goal

Единый справочник по цветам, типографике, отступам, компонентам и принципам дизайна приложения.

---

## 1. Цветовая палитра

### Основные роли

| Роль | HEX | Константа | Где используется |
|------|-----|-----------|------------------|
| **Primary (Teal)** | `#0D9488` | `CommonColors.bodyweightPrimary` | Фон блоков, навигация, карточки |
| **Primary Light** | `#14B8A6` | `CommonColors.bodyweightPrimaryLight` | Акценты, hover |
| **Accent (Coral)** | `#F43F5E` | `CommonColors.bodyweightAccent` | CTA-кнопки, выделение |
| **Background (Mint)** | `#F0FDF4` | `CommonColors.bodyweightBackground` | Фон scaffold |

### Онбординг (Figma 10-718)

| Роль | HEX | Константа |
|------|-----|-----------|
| **Primary/Accent** | `#262135` | `CommonColors.figmaOnboardingPrimary` |
| **Accent (Orange)** | `#F97316` | `CommonColors.figmaOnboardingAccent` |
| **Background** | `#FFFFFF` | `CommonColors.figmaOnboardingBackground` |
| **Strokes/Borders** | `#D9D9D9` | `CommonColors.figmaOnboardingStrokes` |
| **Card — Weight** | `#FFF8E7` | `_weightScreenCream` (onboarding_steps) |
| **Card — Target** | `#F0E6D8` | `_targetWeightScreenCream` |
| **Card — Height** | `#F5E8DC` | `_heightScreenCream` |
| **Card — GenderAge** | `#FDF4E8` | `_genderAgeScreenCream` |

### Профиль / Навигация

| Роль | HEX | Константа |
|------|-----|-----------|
| **Profile Background** | `#262135` | `CommonColors.profileBackground` |
| **Profile Card** | `#3E324A` | `CommonColors.profileCardBackground` |
| **Avatar Border** | `#F7C8DD` | `CommonColors.profileAvatarBorder` |
| **Edit Icon BG** | `#FEE79F` | `CommonColors.profileEditIconBackground` |
| **Text Secondary** | `#B0A8B8` | `CommonColors.profileTextSecondary` |

### Facebook-стиль

| Роль | HEX | Константа |
|------|-----|-----------|
| **Facebook Blue** | `#1877F2` | `CommonColors.facebookBlue` |
| **Background** | `#F0F2F5` | `CommonColors.facebookBackground` |
| **Text Primary** | `#050505` | `CommonColors.facebookTextPrimary` |
| **Text Secondary** | `#65676B` | `CommonColors.facebookTextSecondary` |
| **Border** | `#CCD0D5` | `CommonColors.facebookBorder` |

### Расширенные палитры (шкалы)

- **Aqua**: 13 оттенков (`aqua900`–`aqua10`), основной `#00624F`
- **Orange**: 12 оттенков (`orange900`–`orange10`), основной `#C34700`
- **Gray**: 11 оттенков (`gray900`–`gray0`)
- **Main Blue**: 13 оттенков (`mainBlue900`–`mainBlue10`), основной `#1A73E8`
- **Violet**: 10 оттенков (`violet900`–`violet50`), основной `#262135`
- **Error**: `#A91B34`, **Success**: `#005E28`, **Warning**: `#472A00` — каждый с 10 оттенками

---

## 2. Типографика

### Шрифты

| Шрифт | Назначение |
|-------|------------|
| **Roboto Flex** | Display, Headline, Title, Label — заголовки и акценты |
| **Roboto** | Body — основной текст |
| **DM Serif, Lato, Montserrat** | Доступны, но пока не используются |

### Шкала стилей

| Стиль | Шрифт | Вес | Размер | Высота строки | Letter Spacing |
|-------|-------|-----|--------|---------------|----------------|
| Display Large | RobotoFlex | 600 | 42 | 50 | 0 |
| Display Medium | RobotoFlex | 500 | 40 | 48 | 0 |
| Display Small | RobotoFlex | 500 | 38 | 46 | 0 |
| Headline Large | RobotoFlex | 600 | 24 | 30 | 2.08% |
| Headline Medium | RobotoFlex | 600 | 20 | 25 | 2.5% |
| Headline Small | RobotoFlex | 600 | 18 | 23 | 2.78% |
| Title Large | RobotoFlex | 600 | 23 | 31 | 2.17% |
| Title Medium | RobotoFlex | 600 | 17 | 22 | 2.94% |
| Title Small | RobotoFlex | 500 | 14 | 18 | 3.57% |
| Label Large | RobotoFlex | 500 | 20 | 25 | 2.5% |
| Label Medium | RobotoFlex | 500 | 17 | 21 | 2.94% |
| Label Small | RobotoFlex | 500 | 14 | 18 | 3.57% |
| Body Large | Roboto | 400 | 20 | 25 | 2.5% |
| Body Medium | Roboto | 400 | 16 | 20 | 3.125% |
| Body Small | Roboto | 400 | 14 | 18 | 1.79% |

**Использование в коде:** `FontsManager.headlineMedium`, `FontsManager.bodyLarge`, и т.д.

---

## 3. Отступы и размеры

**Файл:** `lib/common/dimensions.dart`

### Размеры (Dimensions.sN)

```
0  1  2  4  6  8  10  12  14  16  18  20  22  24  26  28  30  32  36  40  48  50  52  56  60  64  72  80  100  112  120  136  144  224
```

### Радиусы скругления (Dimensions.rN)

```
4  6  8  12  16  24  100
```

### Часто используемые

| Назначение | Значение |
|-----------|----------|
| Padding карточек | 16 (`s16`) |
| Горизонтальный padding экрана | 24 (`s24`) |
| Отступ между элементами | 8–12 (`s8`–`s12`) |
| Отступ между секциями | 24–28 (`s24`–`s28`) |
| Высота кнопки | 52–56 |
| Радиус карточки | 12–20 |
| Радиус кнопки | 6–26 |

---

## 4. Компоненты

### 4.1 FacebookCard

Белая карточка с тенью — основной контейнер контента.

| Свойство | Значение |
|----------|----------|
| Фон | Белый |
| Padding | 16 |
| Margin bottom | 8 |
| Радиус | 12 (настраиваемый) |
| Тень | Black 10%, blur 2 |
| Тап | Опциональный `onTap` |

```dart
FacebookCard(
  child: Text('Content'),
  onTap: () {},
)
```

### 4.2 FacebookButton

Кнопка в стиле Facebook.

| Свойство | Значение |
|----------|----------|
| Фон | Facebook Blue (#1877F2) |
| Текст | Белый, 15px, w600 |
| Радиус | 6 |
| Padding | 16h x 12v |
| Ширина | Full-width |
| Варианты | Filled, Outlined |
| Иконка | Опциональная (слева) |

### 4.3 HomeNavigationBar (Figma 46-2279)

Нижняя навигация в стиле приложения.

| Свойство | Значение |
|----------|----------|
| Фон | Dark purple (#3E324A) |
| Радиус верхних углов | 32 |
| Размер кнопки | 48x48 |
| Selected | Белый круг, тёмная иконка |
| Inactive | Тёмный круг, белая иконка |
| Тень | Black 25%, blur 12 |
| Haptic | Да |

### 4.4 RegularAppBar

Кастомный AppBar.

| Свойство | Значение |
|----------|----------|
| Высота | 100 |
| Фон | Белый |
| Elevation | 0 |
| Заголовок | HeadlineMedium, gray900 |
| Назад | SVG-иконка |

### 4.5 Онбординг-компоненты

| Компонент | Описание |
|-----------|----------|
| `_OnboardingLayout` | Общий layout шагов: иконка + заголовок + подзаголовок + контент |
| `_choiceCard` | Карточка выбора со Stack-чекмарком (активность, цель) |
| `_genderCard` | Карточка пола (Male/Female) с чекмарком |
| `_buildGoalStyleBackNextRow` | Back (52x52 outlined) + Next (accent filled) |
| `_buildNextButton` | Full-width CTA-кнопка (56px, accent, radius 20) |
| `_ForecastLineChart` | Линейный график прогноза (fl_chart) |

**Стиль онбординг-карточек:**
- Cream-фон (разный для каждого типа данных)
- Border: `figmaOnboardingStrokes` (#D9D9D9)
- Radius: 20
- Shadow: Black 4%, blur 8, offset (0, 2)
- Слайдеры: `figmaOnboardingPrimary` track/thumb

---

## 5. Тема Material

**Файлы:** `lib/common/common_theme.dart`, `lib/common/theme.dart`

| Свойство | Значение |
|----------|----------|
| Material 3 | Включён |
| Primary | Teal (#0D9488) |
| Secondary | Coral (#F43F5E) |
| Scaffold BG | White |
| Surface | White |
| Card elevation | 0 |
| Card radius | 12 |
| Dialog radius | 12 |
| AppBar | White, без elevation, тёмный текст |
| StatusBar | Transparent, light icons |
| ElevatedButton | Coral BG, white text, radius 6, без elevation |
| Input | White BG, radius 5, без видимой рамки |

---

## 6. Иконки

**Путь:** `assets/flatAway/icons/fitness/`

23 SVG-иконки:

| Иконка | Размер | Описание |
|--------|--------|----------|
| user | 24x24 | Профиль |
| trending_up | 24x24 | Рост / прогресс |
| calendar | 24x24 | Расписание |
| measurements | 24x24 | Измерения |
| bag | 32x32 | Корзина |
| bottle | 26x26 | Бутылка воды |
| fire | 24x24 | Калории |
| clock | 24x24 | Время / таймер |
| heart | 24x24 | Здоровье |
| settings | 24x24 | Настройки |
| home | 24x24 | Главная |

Плюс социальные иконки (google, apple, facebook) для кнопок авторизации.

```dart
SvgPicture.asset(
  'assets/flatAway/icons/fitness/icon_name.svg',
  width: 24,
  height: 24,
  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
)
```

---

## 7. Принципы дизайна

### Цветовая семантика
- **Teal/Aqua** — основной, здоровье, рост
- **Coral/Orange** — действие, CTA, энергия
- **Purple** — профиль, навигация, премиум
- **Gray** — нейтральные, вторичный текст

### Сетка отступов
- Базовая единица: **8px**
- Padding экранов: 24px
- Padding карточек: 16px
- Gaps между элементами: 8–12px
- Gaps между секциями: 24–28px

### Тени
- Карточки: `Black 4-10%, blur 2-8`
- Навигация: `Black 25%, blur 12`
- Онбординг forecast: `Primary 8%, blur 20`

### Принцип "один CTA"
Каждый экран имеет **одну главную кнопку** (Accent/Coral цвет). Вторичные действия — outlined или текстовые.

### Figma-источники
- Типографика: [node 141-647](https://www.figma.com/design/h0zPAkYJTKUxWVnvTFhPR3/Fitness-App?node-id=141-647)
- Иконки: [node 130-601](https://www.figma.com/design/h0zPAkYJTKUxWVnvTFhPR3/Fitness-App?node-id=130-601)
- Онбординг: [Fitness App UIkit Free](https://www.figma.com/design/7wWWqVZMvRV8den173VEz6/)

---

## 8. Файлы дизайн-системы

| Файл | Содержание |
|------|-----------|
| `lib/common/common_colors.dart` | Все цвета и палитры |
| `lib/common/fonts_manager.dart` | Типографика и стили текста |
| `lib/common/dimensions.dart` | Отступы и радиусы |
| `lib/common/common_theme.dart` | Material Theme |
| `lib/common/theme.dart` | AppBar, StatusBar |
| `lib/presentation/common_widgets/facebook_card.dart` | Компонент карточки |
| `lib/presentation/common_widgets/facebook_button.dart` | Компонент кнопки |
| `lib/presentation/common_widgets/home_navigation_bar.dart` | Bottom navigation |
| `lib/common/regular_app_bar.dart` | Кастомный AppBar |
| `docs/FIGMA_ONBOARDING_COLORS.md` | Цвета онбординга из Figma |
| `docs/FIGMA_FITNESS_APP_TYPOGRAPHY.md` | Типографика из Figma |
| `docs/FIGMA_FITNESS_APP_ICONS.md` | Иконки из Figma |
