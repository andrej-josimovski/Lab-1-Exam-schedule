# Распоред за испити – Лабораториска вежба 1

Flutter апликација за преглед на распоред на испити.

## Функционалности
- Листа од 12 испити во картички (`Card`), подредени хронолошко по датум
- За секој испит: предмет, датум, време и простории, со икони
- Различни бои: **зелено** за идни испити, **сиво** (прецртано) за поминати
- Беџ на дното со вкупниот број на испити
- Детален преглед со преостанато време во формат „X дена, Y часа“

## Структура
```
lib/
├── main.dart
├── data/exams_data.dart          # статички (hardcoded) испити
├── models/exam.dart              # класа Exam
├── screens/
│   ├── exam_list_screen.dart     # почетен екран
│   └── exam_detail_screen.dart   # детален преглед
├── utils/date_formatter.dart     # форматирање датум/време
└── widgets/
    ├── exam_card.dart
    ├── exam_count_badge.dart
    └── detail_row.dart
```

## Стартување
```bash
flutter create .      # ги генерира android/ios/web фолдерите
flutter pub get
flutter run
```

## Screenshots
| Листа на испити | Детален преглед (иден) | Детален преглед (поминат) |
|---|---|---|
| ![](screenshots/list.png) | ![](screenshots/detail_future.png) | ![](screenshots/detail_past.png) |
