import 'package:material_ui/material_ui.dart';

import 'lessons/l01_text.dart';
import 'lessons/l02_layout.dart';
import 'lessons/l03_container.dart';
import 'lessons/l04_state.dart';
import 'lessons/l05_input.dart';
import 'lessons/l06_form.dart';
import 'lessons/l07_list.dart';
import 'lessons/l08_grid.dart';
import 'lessons/l09_navigation.dart';
import 'lessons/l10_future.dart';
import 'lessons/l11_animation.dart';
import 'lessons/l12_notifier.dart';

/// Bitta dars: jonli namuna, uning manba fayli va tushuntirish.
class Lesson {
  const Lesson({
    required this.file,
    required this.icon,
    required this.title,
    required this.widgets,
    required this.points,
    required this.task,
    required this.demo,
  });

  /// lib/lessons/ dagi fayl nomi. Natijalar ham shu nom bilan saqlanadi.
  final String file;
  final IconData icon;
  final String title;
  final String widgets;
  final List<String> points;
  final String task;
  final Widget demo;

  String get asset => 'lib/lessons/$file.dart';
}

const lessons = [
  Lesson(
    file: 'l01_text',
    icon: Icons.text_fields,
    title: 'Birinchi widget',
    widgets: 'StatelessWidget, Text',
    points: [
      'Flutter\'da ekrandagi hamma narsa widget: matn, tugma, hatto bo\'sh joy ham.',
      'build() ekranda nima ko\'rinishini qaytaradi. Widget\'lar bir-birining ichiga joylashib, daraxt hosil qiladi.',
      'O\'zgarmaydigan widget oldiga const yozing: Flutter uni qayta yaratmaydi va ilova tezroq ishlaydi.',
    ],
    task: 'O\'z ismingiz yozilgan, 24 o\'lchamli yashil matn qo\'shing.',
    demo: TextLesson(),
  ),
  Lesson(
    file: 'l02_layout',
    icon: Icons.view_column_outlined,
    title: 'Joylashtirish',
    widgets: 'Row, Column, Expanded, Wrap',
    points: [
      'Row yonma-yon, Column ustma-ust joylashtiradi.',
      'mainAxisAlignment — asosiy yo\'nalishda, crossAxisAlignment — ko\'ndalangiga tekislash.',
      'Sariq-qora chiziq chiqsa, bolalar sig\'magan: Expanded, Wrap yoki ListView ishlating.',
    ],
    task: 'Uchta qutini Column ichiga oling va o\'rtadagisini Expanded qiling.',
    demo: LayoutLesson(),
  ),
  Lesson(
    file: 'l03_container',
    icon: Icons.layers_outlined,
    title: 'Bezak va qatlamlar',
    widgets: 'Container, BoxDecoration, Stack',
    points: [
      'padding — ichki, margin — tashqi bo\'sh joy.',
      'BoxDecoration rang, burchak, chegara va soyani beradi. U bor bo\'lsa, color ham uning ichida yoziladi.',
      'Stack qatlamlarni ustma-ust qo\'yadi, Positioned aniq joyini belgilaydi.',
    ],
    task: 'Chap pastki burchakka yurakcha ikonkasini qo\'shing.',
    demo: ContainerLesson(),
  ),
  Lesson(
    file: 'l04_state',
    icon: Icons.exposure_plus_1,
    title: 'Holat va setState',
    widgets: 'StatefulWidget, IconButton',
    points: [
      'Ekranda o\'zgaradigan ma\'lumot bo\'lsa, StatefulWidget kerak.',
      'Qiymatni setState ichida o\'zgartiring, aks holda ekran yangilanmaydi.',
      'onPressed: null — tugma bosilmaydigan bo\'ladi.',
    ],
    task: 'Hisobni nolga qaytaradigan tugma qo\'shing.',
    demo: StateLesson(),
  ),
  Lesson(
    file: 'l05_input',
    icon: Icons.keyboard_outlined,
    title: 'Matn kiritish',
    widgets: 'TextField, TextEditingController',
    points: [
      'Controller yozilgan matnni saqlaydi: controller.text',
      'Controller\'ni dispose() da yopishni unutmang.',
      'InputDecoration yorliq, ikonka va chegarani beradi.',
    ],
    task: 'Ikkinchi maydon qo\'shib, familiyani ham salomlashishga qo\'shing.',
    demo: InputLesson(),
  ),
  Lesson(
    file: 'l06_form',
    icon: Icons.fact_check_outlined,
    title: 'Forma va tekshirish',
    widgets: 'Form, TextFormField, SnackBar',
    points: [
      'validator xato matnini yoki null qaytaradi.',
      'GlobalKey orqali formaning validate() va save() metodlari chaqiriladi.',
      'Ilovadagi tekshiruv qulaylik uchun. Server ham albatta o\'zi tekshirishi kerak.',
    ],
    task: '«Parolni takrorlang» maydonini qo\'shing va ikkalasi mosligini tekshiring.',
    demo: FormLesson(),
  ),
  Lesson(
    file: 'l07_list',
    icon: Icons.list_alt,
    title: 'Ro\'yxat',
    widgets: 'ListView.builder, Dismissible',
    points: [
      'builder faqat ko\'rinib turgan qatorlarni yaratadi.',
      'Qatorni yon tomonga surib o\'chirish uchun Dismissible va takrorlanmas key kerak.',
      'O\'chirgandan keyin «Qaytarish» imkonini bering: xato bosish hammada bo\'ladi.',
    ],
    task: 'Ro\'yxatni alifbo tartibida saralaydigan tugma qo\'shing.',
    demo: ListLesson(),
  ),
  Lesson(
    file: 'l08_grid',
    icon: Icons.grid_view,
    title: 'Panjara',
    widgets: 'GridView.builder, InkWell',
    points: [
      'maxCrossAxisExtent ustunlar sonini ekran eniga qarab o\'zi tanlaydi.',
      'Aniq ustun kerak bo\'lsa: SliverGridDelegateWithFixedCrossAxisCount.',
      'InkWell bosilganda to\'lqin beradi, u Material ichida turishi kerak.',
    ],
    task: 'Tanlangan mevalarning burchagiga ✓ belgisini qo\'ying.',
    demo: GridLesson(),
  ),
  Lesson(
    file: 'l09_navigation',
    icon: Icons.route_outlined,
    title: 'Ekranlar orasida',
    widgets: 'Navigator, MaterialPageRoute',
    points: [
      'push yangi ekran ochadi, pop orqaga qaytaradi.',
      'pop(qiymat) natijani oldingi ekranga beradi, u await bilan kutib oladi.',
      'await\'dan keyin mounted\'ni tekshiring: bu orada ekran yopilgan bo\'lishi mumkin.',
    ],
    task: 'Tanlangan shaharni ro\'yxatda belgilab ko\'rsating.',
    demo: NavigationLesson(),
  ),
  Lesson(
    file: 'l10_future',
    icon: Icons.cloud_download_outlined,
    title: 'Ma\'lumot yuklash',
    widgets: 'Future, FutureBuilder',
    points: [
      'Future — keyinroq keladigan qiymat.',
      'Foydalanuvchi uch holatni ko\'rishi kerak: yuklanmoqda, xato, tayyor.',
      'Future\'ni build() ichida yaratmang, aks holda qayta-qayta yuklanadi.',
    ],
    task: 'Xato matni ostiga «Qayta urinish» tugmasini qo\'shing.',
    demo: FutureLesson(),
  ),
  Lesson(
    file: 'l11_animation',
    icon: Icons.animation,
    title: 'Animatsiya',
    widgets: 'AnimatedContainer, AnimatedSwitcher',
    points: [
      'Animated... widget\'lari qiymat o\'zgarganda oraliq kadrlarni o\'zi chizadi.',
      'curve harakat xarakterini belgilaydi: easeInOut, easeOutBack, bounceOut.',
      '200–600 millisekund yetarli. Undan uzun animatsiya foydalanuvchini kuttiradi.',
    ],
    task: 'curve\'ni Curves.bounceOut ga almashtirib, farqini ko\'ring.',
    demo: AnimationLesson(),
  ),
  Lesson(
    file: 'l12_notifier',
    icon: Icons.shopping_basket_outlined,
    title: 'Umumiy holat',
    widgets: 'ChangeNotifier, ListenableBuilder',
    points: [
      'Bir ma\'lumot bir nechta ekranga kerak bo\'lsa, uni alohida klassga chiqaring.',
      'notifyListeners() tinglovchilarga o\'zgarish haqida xabar beradi.',
      'Provider, Riverpod va Bloc ham shu g\'oyaga qurilgan.',
    ],
    task: 'Savatni tozalaydigan clear() metodi va tugmasini qo\'shing.',
    demo: NotifierLesson(),
  ),
];
