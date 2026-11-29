# Постоянное состояние

На Windows [0config.rpy](../../Monika%20After%20Story/game/0config.rpy) задаёт `config.save_directory = "Monika After Story"`. Стандартный каталог Ren’Py для этой конфигурации — `%APPDATA%\RenPy\Monika After Story`. Среда выполнения использует `renpy.config.savedir`; запись возможна вне рабочей копии даже при запуске из отдельной копии игры.

- `persistent` хранит состояние между сессиями. Объявления `default persistent.…` распределены по модулям. Например, смотри [отношения с Моникой](../../Monika%20After%20Story/game/script-affection.rpy) и [основной цикл](../../Monika%20After%20Story/game/script-ch30.rpy). По ключу найди объявление, читателей, записи и пути загрузки. Переименование сохраняемого ключа меняет контракт данных.
- [zz_backup.rpy](../../Monika%20After%20Story/game/zz_backup.rpy) содержит резервирование и восстановление постоянного состояния, [zz_dm.rpy](../../Monika%20After%20Story/game/zz_dm.rpy) — инфраструктуру миграций данных, [updates.rpy](../../Monika%20After%20Story/game/updates.rpy) и [updates_topics.rpy](../../Monika%20After%20Story/game/updates_topics.rpy) — преобразования при обновлении. Проверяй конкретное чтение старой версии, значения по умолчанию, повторный запуск и отказ.
- Не всё состояние хранится в `persistent`. Например, [zz_calendar.rpy](../../Monika%20After%20Story/game/zz_calendar.rpy) читает и пишет `db.mcal` в `renpy.config.savedir`, а [zz_apikeys.rpy](../../Monika%20After%20Story/game/zz_apikeys.rpy) определяет `FILEPATH_KEYS` как `api_keys.json` в том же каталоге сохранений. Для проверки файловых операций сначала установи фактические пути по исходникам.

## Две независимые поверхности состояния

Каталог исходников не совпадает ни с одной из поверхностей состояния игры, и поверхностей две.

- **Поверхность записи MAS** определяется только `renpy.config.savedir`, то есть значением `config.save_directory` и профилем пользователя. Здесь находятся `persistent`, сохранения слотов, `db.mcal` и `api_keys.json`. Копия игры внутри рабочей копии репозитория на этот путь не влияет.
- **Поверхность чтения DDLC** задаётся в [import_ddlc.rpy](../../Monika%20After%20Story/game/import_ddlc.rpy), label `import_ddlc_persistent`, и не связана с `renpy.config.savedir`: на Windows поиск идёт по `%APPDATA%\RenPy\`, при отсутствии `APPDATA` — по `~\RenPy\`, и проверяет `DDLC/persistent`, затем `DDLC-*/persistent`. [splash.rpy](../../Monika%20After%20Story/game/splash.rpy) вызывает этот label при первом запуске, пока не выставлен `persistent._mas_imported_saves`.

При первом запуске поиск начинается после принятия соглашения о спойлерах. Если найдено несколько совпадений `DDLC-*/persistent`, импорт берёт первое в выдаче `glob` без сортировки и без меню выбора профиля. Игра показывает точный выбранный путь до отдельного подтверждения импорта. Чтение содержимого начинается только после подтверждения. Отдельный каталог сохранений MAS сам по себе личный профиль не изолирует: поиск исходных сохранений проходит по общему `%APPDATA%\RenPy\` независимо от копии игры, и отказ от импорта этот поиск не отменяет.

Для проверки совместимости используй синтетические версии состояния. До живого прогона подтверди изоляцию обеих поверхностей по [правилам Windows](windows.md).
