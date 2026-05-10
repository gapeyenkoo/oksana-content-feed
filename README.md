# Oksana Content — Feed (public)

Публичная выгрузка одобренных идей контент-плана в формате TSV. Используется как источник для Google Sheets через `=IMPORTDATA(...)` и других внешних читателей.

Главный репозиторий с контентным движком (спека агента, аудитория, источники, internal handoffs) — приватный: https://github.com/gapeyenkoo/oksana-content

## Файлы

- `latest.tsv` — самый свежий цикл (одобренные идеи последней недели)
- `archive/wNN.tsv` — архив по неделям (один файл на цикл)

## Структура колонок

`Title`, `Status`, `Track`, `Priority`, `Platform`, `Topic`, `Hook`, `Core Idea`, `Why It Works`, `Adaptation Notes`, `Source URL`, `Source Author`, `Created`, `Week`, `Handed Off`, `User Comment`

## Как использовать в Google Sheets

В пустую таблицу, ячейка `A1`, формула:

```
=IMPORTDATA("https://raw.githubusercontent.com/gapeyenkoo/oksana-content-feed/main/latest.tsv")
```

Sheets обновляет данные автоматически (каждый ~час).

## Как обновляется

В конце каждого цикла content-search-agent (step 13) автоматически:
1. Регенерирует `latest.tsv` из Notion (источник истины).
2. Копирует в `archive/wNN.tsv`.
3. Коммит + push.

Файл `latest.tsv` всегда содержит данные **последней закрытой недели**, т.е. перетирается на каждом цикле.
