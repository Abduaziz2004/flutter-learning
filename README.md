# 📱 Flutter darslari

[![CI](https://github.com/Abduaziz2004/flutter-learning/actions/workflows/ci.yml/badge.svg)](https://github.com/Abduaziz2004/flutter-learning/actions/workflows/ci.yml)

Mobil dasturlashni qadamma-qadam o'rganamiz: har mavzuning **jonli namunasi, izohi va kodi** bitta ilovada.

**▶️ Brauzerda ochish: https://abduaziz2004.github.io/flutter-learning/**

[![Flutter darslari](web/preview.png)](https://abduaziz2004.github.io/flutter-learning/)

## Darslar

| # | Mavzu | Asosiy widget'lar |
|---|---|---|
| 1 | [Birinchi widget](lib/lessons/l01_text.dart) | StatelessWidget, Text |
| 2 | [Joylashtirish](lib/lessons/l02_layout.dart) | Row, Column, Expanded, Wrap |
| 3 | [Bezak va qatlamlar](lib/lessons/l03_container.dart) | Container, BoxDecoration, Stack |
| 4 | [Holat va setState](lib/lessons/l04_state.dart) | StatefulWidget |
| 5 | [Matn kiritish](lib/lessons/l05_input.dart) | TextField, TextEditingController |
| 6 | [Forma va tekshirish](lib/lessons/l06_form.dart) | Form, TextFormField, SnackBar |
| 7 | [Ro'yxat](lib/lessons/l07_list.dart) | ListView.builder, Dismissible |
| 8 | [Panjara](lib/lessons/l08_grid.dart) | GridView.builder, InkWell |
| 9 | [Ekranlar orasida](lib/lessons/l09_navigation.dart) | Navigator |
| 10 | [Ma'lumot yuklash](lib/lessons/l10_future.dart) | Future, FutureBuilder |
| 11 | [Animatsiya](lib/lessons/l11_animation.dart) | AnimatedContainer, AnimatedSwitcher |
| 12 | [Umumiy holat](lib/lessons/l12_notifier.dart) | ChangeNotifier, ListenableBuilder |

Har darsning oxirida kichik mashq bor. O'rganilgan darslar belgilanadi va qurilmada saqlanadi.

## Kompyuterda ishga tushirish

Flutter 3.50 yoki yangirog'i kerak.

```bash
git clone https://github.com/Abduaziz2004/flutter-learning.git
cd flutter-learning
flutter run            # telefon, emulyator yoki Chrome
flutter test
```

Dars faylini o'zgartirib, saqlang: hot reload natijani darhol ko'rsatadi.

## Qanday tuzilgan

- `lib/lessons/` — har dars bitta mustaqil fayl. U ilovaga matn sifatida ham qo'shiladi, shuning uchun ekrandagi kod aynan ishlayotgan kodning o'zi
- `lib/lessons.dart` — darslar ro'yxati va izohlari. Yangi dars uchun fayl yozib, shu yerga qo'shing
- `lib/app/` — ilova qobig'i: bosh sahifa, dars ekrani, kodni ranglash, natijalar
- `test/` — har dars kichik telefon, yotqizilgan telefon va kompyuter o'lchamida ochilib tekshiriladi

Shrift: [Roboto Mono](https://github.com/googlefonts/RobotoMono) (Google).
