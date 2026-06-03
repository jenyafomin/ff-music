# Music Content Automation — Project Instructions

Полуавтоматический конвейер: **музыка (Suno, вручную) → тексты → вирусные видео
(Higgsfield) → автопостинг (YouTube/TikTok/Reels/IG/X/TG) → дистрибуция → релизы**.

## Документы (источник правды)

- Charter: `docs/product/PROJECT_CHARTER.md`
- Architecture: `docs/architecture/ARCHITECTURE.md`
- Toolchain: `docs/architecture/ADR/ADR-0001-toolchain.md`
- Plan: `docs/plan/PLAN.md`
- Risks: `docs/risk/RISK_REGISTER.md`

## Структура контента

- `content/music/` — входные аудио от Suno (mp3/wav)
- `content/lyrics/` — тексты песен (markdown, по треку)
- `content/covers/` — обложки/арты
- `content/videos/` — видео по платформам/форматам
- `content/albums/` — метаданные альбомов, релиз-планы, статусы
- `scripts/` — CLI-обёртки (видео, постинг, пайплайн)
- `config/` — конфиги и шаблоны промптов (без секретов)

## Жёсткие правила

1. **Секреты только в `.env`** (в `.gitignore`). Никогда не в коде/логах/доках.
2. **Стриминги не автоматизируем** — самозалива нет, только через дистрибьютора.
3. **Без серых схем** постинга/накруток — риск банов (см. R3).
4. **Higgsfield через CLI**, не MCP (дешевле по токенам).
5. **Проверка до боя**: каждый автоматизированный шаг тестируется на тест-аккаунте.
6. Платные инструменты не подключаем без явного решения пользователя (ADR-0001).

## Конвенции именования

- Трек: `content/music/<slug>.wav`, тексты: `content/lyrics/<slug>.md`.
- Видео: `content/videos/<slug>/<platform>-<ratio>.mp4` (напр. `tiktok-9x16.mp4`).

## Статус

Фаза 0 (доступы/решения) и Фаза 1–2 (структура/тексты) — стартовые.
Фазы 3–6 (видео/постинг/дистрибуция/пайплайн) — после утверждения ADR-0001.
