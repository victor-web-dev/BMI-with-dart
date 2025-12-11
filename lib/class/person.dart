class Person {
  String _name;
  double _weight;
  double _height;

  Person(this._name, this._weight, this._height);

  String getName() => _name;
  double getWeight() => _weight;
  double getHeight() => _height;

  void setName(String name) => _name = name;
  void setWeight(double weight) => _weight = weight;
  void setHeight(double height) => _height = height;
}
