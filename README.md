# MonikaModDev-Ru

MonikaModDev-Ru — форк Monika After Story для бесплатной Doki Doki Literature Club (DDLC). Он продолжает третий акт: можно возвращаться в комнату Моники, разговаривать с ней, отмечать праздники и играть вместе. Здесь ведётся разработка форка и его русскоязычной документации. Перевод игровых диалогов в эту работу пока не входит.

![Логотип Monika After Story](Monika%20After%20Story/game/mod_assets/menu_new.png)

## Как установить MonikaModDev-Ru на Windows

Готового установщика или архива форка пока нет. Для локальной установки нужен ZIP, собранный из исходников MonikaModDev-Ru. Ниже порядок подготовки по конфигурации проекта. Сборку и запуск на Windows ещё предстоит проверить.

1. Подготовьте отдельную чистую копию бесплатной DDLC. Мод рассчитан на прохождение после финала оригинальной игры. [Сайт DDLC](https://ddlc.moe/)
2. Скачайте исходники форка из ветки `personal/stable`.

   ```powershell
   git clone --branch personal/stable --single-branch https://github.com/FlandreXXX/MonikaModDev-Ru.git
   ```

3. Для сборки подготовьте SDK Ren’Py **6.99.12.4** и отдельную рабочую копию каталога `Monika After Story/` из клона. Из своей установки DDLC поместите `audio.rpa`, `images.rpa`, `scripts.rpa` и `fonts.rpa` в `game/` рабочей копии. Эти файлы нужны проекту при запуске. [SDK Ren’Py](https://www.renpy.org/release/6.99.12) · [Проверка архивов в исходниках](Monika%20After%20Story/game/splash.rpy)
4. В лаунчере SDK выберите подготовленный проект и в разделе **Build Distributions** выберите пакет **DDLC Compatible Mod**. Проект задаёт его как ZIP со скомпилированными сценариями и ресурсами мода. [Конфигурация пакета](Monika%20After%20Story/game/options.rpy)
5. Распакуйте содержимое собранного ZIP в папку с `DDLC.exe` отдельной чистой копии DDLC. Файлы мода должны попасть в её каталог `game/`. Запустите `DDLC.exe` из этой копии.

При тестировании изолируйте две поверхности состояния игры, а не только каталог MAS. Запись идёт в `%APPDATA%\RenPy\Monika After Story`, а при первом запуске мод дополнительно ищет сохранения DDLC в общем каталоге `%APPDATA%\RenPy\` независимо от того, из какой копии игры он запущен. Отдельная копия игры и отдельный каталог сохранений MAS личный профиль не защищают, а отказ от импорта не отменяет поиск. [Рабочая среда Windows](.codex/context/windows.md) · [Сохранения](.codex/context/persistence.md)

## Что есть в форке

- **Разговоры и события.** Моника сама заводит беседы, можно выбрать тему, рассказать о своём настроении, отметить праздник или годовщину.
- **Игры и музыка.** Понг, шахматы, «Виселица», NOU, пианино и музыкальное меню.
- **Подарки и внешний вид.** Монике можно дарить подарки и открывать одежду, причёски и аксессуары. [Наборы спрайтов в репозитории](spritepacks/)

## Как помочь проекту

Ошибки и предложения по MonikaModDev-Ru можно оставить в [задачах форка](https://github.com/FlandreXXX/MonikaModDev-Ru/issues). Для правок откройте PR в `personal/stable`. Ветка `master` служит зеркалом MAS. Исходники используют Ren’Py 6.99 и Python 2. [Руководство участника](CONTRIBUTING.md) · [Стиль кода](STYLE.md) · [Проверки](TESTING.md)

| Что хотите изменить | Где смотреть |
| --- | --- |
| Темы для разговора | [script-topics.rpy](Monika%20After%20Story/game/script-topics.rpy) |
| Приветствия и прощания | [script-greetings.rpy](Monika%20After%20Story/game/script-greetings.rpy), [script-farewells.rpy](Monika%20After%20Story/game/script-farewells.rpy) |
| Настроения, истории, комплименты и извинения | [script-moods.rpy](Monika%20After%20Story/game/script-moods.rpy), [script-stories.rpy](Monika%20After%20Story/game/script-stories.rpy), [script-compliments.rpy](Monika%20After%20Story/game/script-compliments.rpy), [script-apologies.rpy](Monika%20After%20Story/game/script-apologies.rpy) |
| Основной цикл и регистрация событий | [script-ch30.rpy](Monika%20After%20Story/game/script-ch30.rpy), [definitions.rpy](Monika%20After%20Story/game/definitions.rpy), [event-handler.rpy](Monika%20After%20Story/game/event-handler.rpy) |

При добавлении темы возьмите за образец соседнее событие. `Event` связывает уникальный `eventlabel` с одноимённым `label`. Параметр `random` включает тему в случайные беседы, а `pool` позволяет выбирать её в меню при выполнении условий события.

[Документация проекта](docs/README.md) · [Карта исходников](.codex/context/INDEX.md) · [Инструкции для агентов](AGENTS.md)

## Авторы и условия использования

MonikaModDev-Ru основан на Monika After Story, созданном сообществом, в том числе анонимными участниками 4chan. Doki Doki Literature Club, её персонажи и оригинальные материалы принадлежат Team Salvato. [Исходный проект MAS](https://github.com/Monika-After-Story/MonikaModDev) · [Авторы MAS](CREDITS.md) · [Лицензия MAS](LICENSE.md) · [Правила Team Salvato](https://teamsalvato.com/ip-guidelines) · [Использование материалов](docs/materials.md)
