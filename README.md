# Oksana Content — Feed (public)

Публичная выгрузка одобренных идей контент-плана в формате TSV. Используется как источник для Google Sheets через `=IMPORTDATA(...)`.

Главный приватный репозиторий с движком (спека агента, аудитория, источники, internal handoffs): https://github.com/gapeyenkoo/oksana-content

## Файлы

- **`approved.tsv`** — все одобренные идеи всех циклов в одном файле. Накапливается. Это то, что читает Google Sheets.
- **`archive/wNN.tsv`** — иммутабельные снимки по неделям. Один файл на цикл. Источник для пересборки `approved.tsv`.
- **`scripts/build_approved.sh`** — пересобирает `approved.tsv` из всех `archive/wNN.tsv` (header + конкатенация).

## Структура колонок

`Title`, `Status`, `Track`, `Priority`, `Platform`, `Topic`, `Hook`, `Core Idea`, `Why It Works`, `Adaptation Notes`, `Source URL`, `Source Author`, `Created`, `Week`, `Handed Off`, `User Comment`

## Как использовать в Google Sheets

В пустую таблицу, ячейка `A1`, формула:

```
=IMPORTDATA("https://raw.githubusercontent.com/gapeyenkoo/oksana-content-feed/main/approved.tsv")
```

Sheets обновляет данные автоматически (~раз в час). Старые недели остаются — новые добавляются ниже.

## Как обновляется

В конце каждого цикла content-search-agent (step 11 + step 13):
1. Записывает новый `archive/wNN.tsv` с одобренными идеями цикла.
2. Запускает `scripts/build_approved.sh` — пересобирает `approved.tsv` из всех архивов.
3. Коммит + push.

`approved.tsv` всегда содержит **полную историю** одобренных идей. Если нужны данные конкретной недели — `archive/wNN.tsv`.
