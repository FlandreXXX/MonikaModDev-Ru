# Постоянное состояние

На Windows [0config.rpy](../../Monika%20After%20Story/game/0config.rpy) задаёт `config.save_directory = "Monika After Story"`. Стандартный каталог Ren’Py для этой конфигурации — `%APPDATA%\RenPy\Monika After Story`. Рантайм использует `renpy.config.savedir`; запись возможна вне checkout даже при запуске из отдельной копии игры.

- `persistent` хранит состояние между сессиями. Объявления `default persistent.…` распределены по модулям. Например, смотри [отношения с Моникой](../../Monika%20After%20Story/game/script-affection.rpy) и [основной цикл](../../Monika%20After%20Story/game/script-ch30.rpy). По ключу найди объявление, читателей, записи и пути загрузки. Переименование сохраняемого ключа меняет контракт данных.
- [zz_backup.rpy](../../Monika%20After%20Story/game/zz_backup.rpy) содержит резервирование и восстановление постоянного состояния, [zz_dm.rpy](../../Monika%20After%20Story/game/zz_dm.rpy) — инфраструктуру миграций данных, [updates.rpy](../../Monika%20After%20Story/game/updates.rpy) и [updates_topics.rpy](../../Monika%20After%20Story/game/updates_topics.rpy) — преобразования при обновлении. Проверяй конкретное чтение старой версии, значения по умолчанию, повторный запуск и отказ.
- Не всё состояние хранится в `persistent`. Например, [zz_calendar.rpy](../../Monika%20After%20Story/game/zz_calendar.rpy) читает и пишет `db.mcal`, а [zz_apikeys.rpy](../../Monika%20After%20Story/game/zz_apikeys.rpy) определяет `api_keys.json` в каталоге сохранений. Для проверки файловых операций сначала установи фактические пути по исходникам.

Для проверки совместимости используй синтетические версии состояния. До живого прогона подтверди изоляцию путей по [правилам Windows](windows.md).
