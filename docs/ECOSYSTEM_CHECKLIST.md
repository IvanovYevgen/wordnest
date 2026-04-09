# MOBILE ECOSYSTEM CHECKLIST — WordNest

Status legend: [x] Done | [~] In Progress | [ ] Not Started

---

## PRODUCT PRINCIPLES

- [x] **1. One Problem App** — WordNest = 100 essential English words. One task only.
- [x] **2. Fast Win** — User sees first flashcard in <10 seconds after install. No barriers.
- [x] **3. No Login Barrier** — No registration at launch. User starts learning immediately.
- [x] **4. Achievement-Based Progression** — Triggers: >=20 words, >=2 sessions, >=3 min in app.
- [ ] **5. Soft Login** — "Save progress across all apps" prompt after achievement trigger.
- [x] **6. Universal Account** — Single account across all ecosystem apps. Firebase Auth shared.
- [x] **7. Ecosystem Feeling** — Unified UX, navigation, branding across all apps.
- [ ] **8. Learning Path** — Other apps shown as "next level", not ads.
- [ ] **9. Continuous Cross-Promotion** — Cross-promo on: completion, progress, settings, achievements.
- [x] **10. Micro Apps Strategy** — WordNest is first micro app. Template-ready architecture.
- [ ] **11. App Factory** — Shared template. Change: language, content, theme.
- [ ] **12. Internal User Funnel** — App -> App -> App -> Ecosystem flow.
- [x] **13. Retention First** — Streak, daily word, comeback reminder, push notifications.
- [x] **14. Trust Before Monetization** — No monetization yet. Value first.
- [ ] **15. Infinite Loop Design** — User continuously moves within ecosystem.
- [x] **16. Design System Implementation** — Имплементировать дизайн-систему из [DESIGN_SYSTEM.md](DESIGN_SYSTEM.md): цвета (Teal/Coral/Purple), типографика (Roboto Flex + Roboto), отступы (8px grid), компоненты (FacebookCard, HomeNavigationBar, RegularAppBar), Material 3 тема. Единый визуальный стиль по всему приложению.

## HOOKED MODEL — HABIT FORMATION PRINCIPLES

Цикл: **Trigger → Action → Variable Reward → Investment**. Чем чаще пользователь проходит цикл, тем сильнее привычка и меньше зависимость от внешних триггеров.

### Trigger (триггеры)
- [x] **H1. External Triggers** — Push-уведомления только полезные и редкие (не чаще 1–2 в день): напоминание о daily word, streak at risk, достижение мини-цели.
- [x] **H2. Internal Triggers** — Скука/ожидание → открыть приложение для быстрой сессии. Любопытство → "сколько слов я уже знаю?". Дизайн формирует эти ассоциации.
- [x] **H3. Single CTA on Home** — Один главный призыв к действию на главном экране (например, "Start Lesson" или "Learn Next Word").

### Action (действие)
- [x] **H4. Minimal Effort** — Действие в один-два тапа. Никаких длинных форм или лишних шагов перед основной активностью.
- [x] **H5. Short Onboarding** — Короткий онбординг (3–5 экранов), с возможностью пропустить. Первое действие после онбординга — сразу flashcard (момент "вау").
- [x] **H6. No Empty States** — После онбординга не показывать пустой экран. Сразу предложить первую карточку или показать прогресс.

### Variable Reward (переменная награда)
- [x] **H7. Progress Visibility** — Прогресс всегда виден: счётчик выученных слов, streak, уровень. Обновляемые метрики при каждом входе.
- [x] **H8. Unpredictable Elements** — Элемент непредсказуемости: random daily word, разные карточки, новые достижения. Не "всё одинаково каждый день".
- [x] **H9. Visual Rewards** — Анимации при достижении мини-целей (streak milestone, level up, all words learned in category). Галочки, прогресс-бары.
- [ ] **H9a. Lottie Celebration Animations** — Крутые анимационные переходы и награды (Lottie): конфетти, трофеи, звёзды, fireworks при достижениях. Разные анимации для разных событий (первое слово, 10/50/100 слов, streak milestones, level up). **TODO: попросить у пользователя набор Lottie-анимаций.**
- [x] **H10. Personalized Feedback** — Персонализированная обратная связь: "You learned 15 words this week", "At this pace you'll finish in 10 days".

### Investment (инвестиция)
- [x] **H11. Accumulated Value** — Накопленные данные как ценность: история прогресса, статистика, streaks. Показывать: "X words learned", "Y day streak".
- [x] **H12. Data Sync** — Синхронизация (Firebase) сохраняет инвестицию при переустановке. Не давать ощущения "всё пропало".
- [x] **H13. Feedback on Save** — После каждого действия — обратная связь: "Word learned!", "Progress saved", "New achievement!".

### Validation Rule
> Все новые фичи и экраны проверяются вопросом: **как это усиливает триггер, упрощает действие, даёт переменную награду или увеличивает инвестицию?**

## ANALYTICS PRINCIPLES

- [x] **17. Track Everything** — Events: screen_opened, button_clicked, lesson_started, lesson_completed, word_learned, achievement_reached, crosspromo_shown, crosspromo_clicked, login_shown, login_success, app_recommended, app_installed_from_network.
- [x] **18. Funnel Visibility** — Where user entered, stopped, exited, got lost.
- [ ] **19. Data Driven Iteration** — All changes through data, not feelings.
- [ ] **20. Cross-App Analytics** — All apps send events to single analytics system.

## UPDATE CONTROL

- [x] **21. Forced Update System** — Remote Config: min_supported_version, recommended_version, force_update_enabled. Soft/Hard update flows.
- [x] **22. Remote Control** — Feature flags, AB tests, cross promo configs, paywall configs, update policies. No new release needed.

## PLATFORM PRINCIPLES

- [x] **23. Shared Infrastructure** — Auth module ready. Analytics, push, remote config, paywall, cross-promo pending.
- [ ] **24. Release Speed** — New app <= 2 days from template.
- [ ] **25. Publisher Growth Strategy** — Grow publisher account, not single app.
- [x] **26. Ecosystem > App** — Architecture designed for ecosystem from day one.
- [x] **27. Service Abstraction Layer** — Все внешние сервисы (auth, analytics, push, remote config) за абстракцией (AuthService, AnalyticsService и т.д.). Никаких прямых вызовов Firebase из UI. Это позволит безболезненно мигрировать на свой бэкенд.

## BACKEND MIGRATION ROADMAP

Стратегия: Firebase сейчас → свой Go-бэкенд когда экосистема вырастет (20–50 приложений, 100K+ MAU).

### Phase 1 — Firebase (сейчас, 0–20 приложений)
- [x] **B1. Firebase Auth** — Email + Google Sign-In. Работает.
- [x] **B2. Firebase Analytics** — Единая аналитика по всем приложениям.
- [x] **B3. Firebase Remote Config** — Feature flags, cross-promo configs, update policies.
- [x] **B4. Firebase Cloud Messaging** — Push-уведомления.
- [x] **B5. Firestore/RTDB** — Синхронизация прогресса юзера между устройствами.

### Phase 2 — Go Backend (20+ приложений, 100K+ MAU)
- [ ] **B6. Go API Server** — Единый бэкенд для всей экосистемы. JWT auth, REST/gRPC API. Один бинарник, VPS $5–20/мес.
- [ ] **B7. Unified User Profile** — Один аккаунт юзера на все 50 приложений. Прогресс, настройки, достижения — всё в одном месте.
- [ ] **B8. Cross-App Analytics Engine** — Свой аналитический движок: фаннелы, retention, кросс-апп поведение юзеров.
- [ ] **B9. Smart Cross-Promo Engine** — Рекомендации "какое приложение показать следующим" на основе поведения юзера.
- [ ] **B10. Centralized Push Service** — Единый сервис push-рассылок на все приложения.
- [ ] **B11. Remote Config Dashboard** — Свой dashboard для управления feature flags, AB-тестами, paywall configs по всем приложениям.

### Принцип миграции
> Firebase → Go backend — **постепенно, сервис за сервисом**. Сначала auth (JWT), потом analytics, потом push. Приложения переключаются через Remote Config (меняется endpoint). UI не трогаем — меняем только реализацию сервис-абстракций.

---

## CURRENT APP STATUS

| Feature | Status |
|---|---|
| 100 words + 15 languages | Done |
| Flashcards with flip animation | Done |
| TTS pronunciation | Done |
| Spaced repetition (Leitner) | Done |
| Language selection | Done |
| Progress tracking | Done |
| Dark mode | Done |
| Firebase Auth (email + Google) | Done (soft, not blocking) |
| Streak system | Done |
| Daily word | Done |
| Achievement system | Done |
| Celebration animations | Done |
| Push notifications (local) | Done |
| Analytics (Firebase) | Done |
| Remote Config | Done |
| Firestore sync | Done |
| Onboarding (3 screens) | Done |
| Design system theme | Done |
| Service abstraction layer | Done |
| Cross-promotion | Not started |

---

*Last updated: 2026-04-09*
