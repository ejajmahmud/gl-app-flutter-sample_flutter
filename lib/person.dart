class Person {
  Person(this._name, this._age);

  final String _name;
  final int _age;

  String get name => _name;
  int get age => _age;

  String describe() => '$_name ($_age)';
}
