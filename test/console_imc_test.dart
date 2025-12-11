import 'package:console_imc/class/bmi.dart';
import 'package:console_imc/class/person.dart';

import 'package:test/test.dart';

void main() {
  group("Testing Person class", () {
    Person p1 = Person("john", 90, 2.0);
    test("Check if Person is not null", () {
      expect(p1, isNotNull);
    });

    test("Check if Person is of type Person", () {
      expect(p1, isA<Person>());
    });

    test("Check if Person getName returns the correct value", () {
      expect(p1.getName(), equals("john"));
    });
    test("Check if Person getWeight returns the correct value", () {
      expect(p1.getWeight(), equals(90));
    });
    test("Check if Person getHeight returns the correct value", () {
      expect(p1.getHeight(), equals(2.0));
    });
  });

  group("Testing BMI Class", () {
    Bmi bmi = Bmi();
    double height = 1.80;
    double weight = 90;

    test("Check if Bmi is of type Bmi", () {
      expect(bmi, isA<Bmi>());
    });

    test("Check if Calculate returns a double", () {
      expect(Bmi.calculateBMI(weight, height), isA<double>());
    });

    test("Check if Calculate param weight 0, throws ArgumentError", () {
      expect(() => Bmi.calculateBMI(0, height), throwsA(isA<ArgumentError>()));
    });

    test("Check if Calculate param height 0, throws ArgumentError", () {
      expect(() => Bmi.calculateBMI(weight, 0), throwsA(isA<ArgumentError>()));
    });

    group("Check if report method returns all options", () {
      test("Check BMi: < 16", () {
        expect(Bmi.report(15), equals("Magreza grave"));
      });

      test("Check BMi: bmi >= 16 && bmi < 17", () {
        expect(Bmi.report(16), equals("Magreza moderada"));
      });
      test("Check BMi: bmi >= 17 && bmi < 18.5", () {
        expect(Bmi.report(17), equals("Magreza leve"));
      });

      test("Check BMi: 18.5 && bmi < 25", () {
        expect(Bmi.report(20), equals("Saudavel"));
      });

      test("Check BMi: bmi >= 25 && bmi < 30", () {
        expect(Bmi.report(27), equals("Sobrepeso"));
      });
      test("Check BMi: bmi >= 30 && bmi < 35", () {
        expect(Bmi.report(34), equals("Obesidade Grau 1"));
      });
      test("Check BMi: bmi >= 35 && bmi < 40", () {
        expect(Bmi.report(35), equals("Obesidade Grau 2 (severa)"));
      });
      test("Check BMi: bmi > 40", () {
        expect(Bmi.report(41), equals("Obesidade Grau 3 (morbida)"));
      });
    });
  });
}
