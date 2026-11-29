# Monika After Story — MonikaModDev-Ru

**Monika After Story (MAS)** — бесплатный фанатский мод для Doki Doki Literature Club, который продолжает третий акт. После финала можно вернуться в комнату Моники, разговаривать с ней, играть и проводить время вместе. [Сайт Monika After Story](https://www.monikaafterstory.com/)

![Логотип Monika After Story](Monika%20After%20Story/game/mod_assets/menu_new.png)

## Что есть в игре

- **Разговоры.** Моника сама заводит беседы, а вы можете выбрать тему, рассказать о своём настроении или сделать ей комплимент.
- **Встречи и события.** Моника отмечает праздники и годовщины. Некоторые встречи зависят от даты и того, сколько времени вы провели вместе.
- **Игры и музыка.** С Моникой можно сыграть в понг, шахматы, «Виселицу» или NOU, сыграть мелодию на пианино и включить музыку.
- **Подарки и внешний вид.** Дарите Монике подарки и открывайте одежду, причёски и аксессуары. Дополнительные наборы спрайтов публикуются вместе с релизами оригинала. [Наборы спрайтов MAS](https://github.com/Monika-After-Story/MonikaModDev/releases/latest)

## Как установить оригинальный MAS

MonikaModDev-Ru — рабочий форк с русскоязычной документацией. Готовых сборок форка пока нет. Для игры используйте релиз команды MAS. [Оригинальный репозиторий](https://github.com/Monika-After-Story/MonikaModDev)

1. Сначала пройдите оригинальную Doki Doki Literature Club. Для MAS подготовьте отдельную чистую копию DDLC без других модов. [Сайт DDLC](https://ddlc.moe/)
2. На странице релизов MAS выберите установщик для своей ОС. Запустите его, укажите каталог игры и следуйте подсказкам. [Релизы MAS](https://www.monikaafterstory.com/releases.html)
3. Запустите DDLC из папки, в которую установили мод. На Windows это `DDLC.exe`.

Если установщик не запускается, скачайте **Zips → Regular** со страницы релизов. На Windows распакуйте содержимое архива в папку с `DDLC.exe`, чтобы файлы мода попали в существующий каталог `game/`. Архив `Source code` на GitHub предназначен для разработки. [Частые вопросы на русском](FAQ.md) · [FAQ оригинала](https://github.com/Monika-After-Story/MonikaModDev/wiki/FAQ)

## Как помочь проекту

- **Сообщить об ошибке или предложить изменение.** Если вопрос касается этого форка, откройте задачу в [MonikaModDev-Ru](https://github.com/FlandreXXX/MonikaModDev-Ru/issues). Ошибки, воспроизводимые в релизе оригинального MAS, описывайте в [репозитории MAS](https://github.com/Monika-After-Story/MonikaModDev/issues).
- **Прислать правку.** Откройте PR в `personal/stable`. В этой ветке ведётся работа над форком, а `master` служит зеркалом оригинала. Исходники используют Ren’Py 6.99 и Python 2. [Руководство участника](CONTRIBUTING.md) · [Стиль кода](STYLE.md) · [Проверки](TESTING.md)
- **Найти нужный файл.** Начните с таблицы ниже или откройте полный путеводитель. [Документация проекта](docs/README.md) · [Карта исходников](.codex/context/INDEX.md) · [Инструкции для агентов](AGENTS.md)

| Что хотите изменить | Где смотреть |
| --- | --- |
| Темы для разговора | [script-topics.rpy](Monika%20After%20Story/game/script-topics.rpy) |
| Приветствия и прощания | [script-greetings.rpy](Monika%20After%20Story/game/script-greetings.rpy), [script-farewells.rpy](Monika%20After%20Story/game/script-farewells.rpy) |
| Настроения, истории, комплименты и извинения | [script-moods.rpy](Monika%20After%20Story/game/script-moods.rpy), [script-stories.rpy](Monika%20After%20Story/game/script-stories.rpy), [script-compliments.rpy](Monika%20After%20Story/game/script-compliments.rpy), [script-apologies.rpy](Monika%20After%20Story/game/script-apologies.rpy) |
| Основной цикл и регистрация событий | [script-ch30.rpy](Monika%20After%20Story/game/script-ch30.rpy), [definitions.rpy](Monika%20After%20Story/game/definitions.rpy), [event-handler.rpy](Monika%20After%20Story/game/event-handler.rpy) |

При добавлении темы возьмите за образец соседнее событие. `Event` связывает уникальный `eventlabel` с одноимённым `label`. Параметр `random` добавляет тему в случайные беседы, а `pool` делает её доступной для выбора в меню при выполнении условий события. [Руководство MAS по диалогам](https://github.com/Monika-After-Story/MonikaModDev/wiki/Dialogue-Coding)

## Сообщество

Ноты для пианино, наборы спрайтов, дополнительные моды и переводы можно найти в [обсуждениях MAS](https://github.com/Monika-After-Story/MonikaModDev/discussions). Для общения есть [Discord сообщества](https://discord.gg/monika-after-story). Если хотите сделать собственный мод для DDLC, у команды MAS есть [DDLC Mod Template](https://github.com/Monika-After-Story/DDLCModTemplate).

## Авторы и условия использования

Monika After Story создан сообществом, в том числе анонимными участниками 4chan. DDLC, её персонажи и оригинальные материалы принадлежат Team Salvato. [Авторы MAS](CREDITS.md) · [Лицензия MAS](LICENSE.md) · [Правила Team Salvato](https://teamsalvato.com/ip-guidelines) · [Использование материалов](docs/materials.md)
