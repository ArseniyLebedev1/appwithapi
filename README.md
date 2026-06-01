# appwithapi

Flutter-приложение для задания "Приложение с API".

## Что реализовано

- Получение данных с публичного API через `Dio`.
- Парсинг JSON в модель `Post`.
- Отображение полученных данных на главном экране.
- Состояния загрузки, ошибки и повторной загрузки.

API: `https://jsonplaceholder.typicode.com/posts`

## Запуск

```bash
flutter pub get
flutter run
```

## Проверка

```bash
flutter analyze
flutter test
```
