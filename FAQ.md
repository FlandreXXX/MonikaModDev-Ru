# Частые вопросы

## Установка оригинального MAS

Для оригинального MAS нужна чистая совместимая копия DDLC и собранный архив мода из [релизов оригинала](https://github.com/Monika-After-Story/MonikaModDev/releases). Следуй инструкции к архиву выбранной версии. Старый видеоурок принадлежит Querxes. [Видео Querxes](https://youtu.be/eH5Q4Xdlg6Y)

Через Steam папку установки можно открыть из меню управления или свойств игры. Для обычной установки используй выбранный при установке каталог. В унаследованном FAQ для macOS без Steam указан путь внутри приложения `Contents/Resources/autorun/`. При переупаковке проверь, что содержимое мода оказалось в ожидаемом `game/` без лишнего уровня вложенности. Нераспакованный архив и исходники из Git не служат готовым пакетом.

## Типичные проблемы оригинала

- Открывается обычная DDLC. Проверь выбранную копию игры и вложенность файлов в `game/`.
- Серый экран показывает traceback, который также может появиться в `traceback.txt` в каталоге игры. Перед отправкой отчёта убери локальные пути и личные данные.
- Сообщение `Exception: DDLC archive files not found in /game folder. Check installation and try again.` указывает, что нужно проверить наличие оригинальных `images.rpa`, `scripts.rpa`, `audio.rpa` и `fonts.rpa` в своей установке.
- Сообщение `The label chara_monika_scare is defined twice, at` может указывать на установку исходников вместо готового пакета MAS.
- Некоторые мини-игры открываются со временем, пока игрок проводит время с Моникой.

## Темы, спрайты и моддинг

Унаследованный свободный ввод убрали из-за тупиковых ответов системы ключевых слов. Исторические ответы MAS о чат-боте, озвучке, переводах и анимации описывают решения авторов на тот момент. Состояние конкретной функции проверяй по исходникам и [оригинальному FAQ](https://github.com/Monika-After-Story/MonikaModDev/wiki/FAQ).

Коды выражений просматривают через [Sprite Previewer](Monika%20After%20Story/game/dev/dev_exp_previewer.rpy) в подготовленной dev-среде. Красный код в предпросмотре может означать, что выражение ещё не объявлено. Если образ исчезает, проверь наличие соответствующего изображения и версию игрового дерева. [Снимок инструмента](docs/spritepreviewer.png)

Для создания собственного мода авторы MAS ссылались на [DDLC Mod Template](https://github.com/therationalpi/DDLCModTemplate) и [r/DDLCMods](https://www.reddit.com/r/DDLCMods/). Использование кода и материалов регулируют [условия MAS и правила Team Salvato](docs/materials.md).

## Участие и помощь

Для предложений форку смотри [CONTRIBUTING.md](CONTRIBUTING.md). Для оригинала доступны [задачи и предложения](https://github.com/Monika-After-Story/MonikaModDev/issues), [обсуждения](https://github.com/Monika-After-Story/MonikaModDev/discussions), [Discord MAS](https://discord.gg/monika-after-story) и [руководство по устранению проблем](https://github.com/Monika-After-Story/MonikaModDev/wiki/Troubleshooting). Вклад в оригинал включает темы, художественные работы, тестирование и код.
