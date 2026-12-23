# DTech Sideload

DTech Sideload — проект для macOS + iOS. Цель: собственный интерфейс DTech поверх проверенного механизма AltStore/AltServer.

## Что уже подготовлено в этой ветке
- Отдельные SwiftUI-экраны DTech для iOS и macOS.
- Чтение AltStore-compatible HTTPS JSON sources и показ каталога приложений.
- Базовые экраны библиотеки IPA на Mac и каталога на iPhone.
- Скрипт получения официального upstream AltStore с submodules.

## Важно о текущем статусе
Это **не готовый IPA installer**. UI и каталог — самостоятельные части. Реальная установка, подпись, pairing и Wi‑Fi refresh должны быть подключены к upstream AltStore/AltServer targets и проверены на физическом iPhone. Нельзя обещать установку произвольных IPA только средствами обычного iOS-приложения.

## Следующий этап интеграции
1. Сначала собрать оригинальные схемы AltStore/AltServer в Xcode.
2. Создать DTech targets на основе соответствующих upstream targets, сохранив build phases, entitlements, frameworks, submodules и license notices.
3. Подключить SwiftUI-экраны DTech к iOS target и macOS UI к AltServer companion target.
4. Перенести поток установки/обновления IPA на существующий AltStore app-management pipeline, не реализовывать подпись заново.
5. Проверить USB pairing, подпись и установку на реальном iPhone; затем Wi‑Fi refresh.

## Ограничения Apple
Обычное iOS-приложение не может бесшумно устанавливать произвольные IPA. Нужны поддерживаемый Apple механизм, подпись и provisioning. Бесплатная подпись имеет ограничения и срок действия. DTech не может отменить эти правила.

## Лицензии
Upstream AltStore — AGPL-3.0; зависимости имеют собственные лицензии. При распространении производной сборки необходимо сохранить уведомления и выполнить условия соответствующих лицензий.

## Запуск upstream
На Mac запусти `scripts/prepare-upstream.command` из этой папки. Скрипт скачивает официальный исходный проект и открывает workspace. DTech Swift-файлы пока являются отдельными исходниками и не подключены автоматически к upstream Xcode targets.
