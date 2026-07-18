import 'person.dart';

class Teacher extends Person {
  Teacher(super.name, super.age, this._subject);

  final String _subject;

  String get subject => _subject;

  @override
  String describe() => '${super.describe()} - teaches $_subject';
}
