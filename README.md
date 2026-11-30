# MonikaModDev-Ru

MonikaModDev-Ru — форк Monika After Story для бесплатной Doki Doki Literature Club (DDLC). Он продолжает третий акт: можно возвращаться в комнату Моники, разговаривать с ней, отмечать праздники и играть вместе. Здесь ведётся разработка форка и его русскоязычной документации. Перевод игровых диалогов в эту работу пока не входит.

![Логотип Monika After Story](Monika%20After%20Story/game/mod_assets/menu_new.png)

## Как запустить MonikaModDev-Ru из исходников на Windows

Для локальной разработки нужны Git, PowerShell 7.2 или новее и установленная оригинальная DDLC. Стенд использует нативный SDK Ren’Py **6.99.12.4** со встроенным Python 2.7.

Мод рассчитан на прохождение после финала оригинальной игры. Укажите фактический каталог вашей установки DDLC. [Сайт DDLC](https://ddlc.moe/)

```powershell
git clone --branch personal/stable --single-branch https://github.com/FlandreXXX/MonikaModDev-Ru.git
Set-Location MonikaModDev-Ru
$ddlc = 'C:\Program Files (x86)\Steam\steamapps\common\Doki Doki Literature Club'
pwsh -NoProfile -File tools/mas-dev.ps1 -DdlcPath $ddlc
pwsh -NoProfile -File tools/mas-dev.ps1 -DdlcPath $ddlc -Action Run -Profile smoke
```

При первом вызове скрипт скачивает официальный SDK и сверяет SHA-256. Следующие вызовы используют установленный SDK. Каждый вызов подготавливает свежую рабочую копию из текущих файлов форка и ресурсов DDLC. Повторите команду после правок. Для продолжения игры укажите тот же профиль. Для чистого начала выберите новое имя.

Скрипт выводит пути к рабочей копии и диагностике. [Рабочая среда Windows](.codex/context/windows.md) · [Базовый игровой прогон](TESTING.md)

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
