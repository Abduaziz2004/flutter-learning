import 'package:material_ui/material_ui.dart';

/// Form bir nechta maydonni birga tekshiradi.
class FormLesson extends StatefulWidget {
  const FormLesson({super.key});

  @override
  State<FormLesson> createState() => _FormLessonState();
}

class _FormLessonState extends State<FormLesson> {
  final _formKey = GlobalKey<FormState>(); // formaga tashqaridan murojaat uchun
  bool _hidden = true;
  String? _phone;

  // validator: xato matni yoki null (hammasi joyida)
  String? _checkPhone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    return digits.length == 9 ? null : '9 ta raqam yozing: 90 123 45 67';
  }

  String? _checkPassword(String? value) {
    if ((value ?? '').length < 8) return 'Kamida 8 belgi';
    if (!value!.contains(RegExp(r'\d'))) return 'Kamida bitta raqam bo\'lsin';
    return null;
  }

  void _submit() {
    // validate() hamma validator'ni chaqiradi va xatolarni ko'rsatadi
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save(); // onSaved'larni chaqiradi
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('Qabul qilindi: +998 $_phone')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Telefon',
              prefixText: '+998 ',
              border: OutlineInputBorder(),
            ),
            validator: _checkPhone,
            onSaved: (value) => _phone = value,
          ),
          const SizedBox(height: 16),
          TextFormField(
            obscureText: _hidden,
            decoration: InputDecoration(
              labelText: 'Parol',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                tooltip: _hidden ? 'Ko\'rsatish' : 'Yashirish',
                icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off),
                onPressed: () => setState(() => _hidden = !_hidden),
              ),
            ),
            validator: _checkPassword,
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _submit, child: const Text('Kirish')),
        ],
      ),
    );
  }
}
