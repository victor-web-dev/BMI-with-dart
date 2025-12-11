enum BmiRange {
  severeThinness('Magreza grave'),
  moderateThinness('Magreza moderada'),
  mildThinness('Magreza leve'),
  normal('Saudavel'),
  overweight('Sobrepeso'),
  obese1('Obesidade Grau 1'),
  obese2('Obesidade Grau 2 (severa)'),
  obese3('Obesidade Grau 3 (morbida)');

  final String value;

  const BmiRange(this.value);
}

// classe de calculo de imc
class Bmi {
  // calculo de imc
  static double calculateBMI(double weight, double height) {
    if (weight <= 0 || height <= 0) {
      throw ArgumentError("Params can't be zero or negative");
    }
    //Limita pra 2 decimais.
    String fixedValue = (weight / (height * height)).toStringAsFixed(2);

    return double.parse(fixedValue);
  }

  // retorna a classificacao do imc
  static String report(double bmi) {
    if (bmi < 0) {
      throw ArgumentError("Param can't be negative");
    }

    if (bmi < 16) return BmiRange.severeThinness.value;
    if (bmi >= 16 && bmi < 17) return BmiRange.moderateThinness.value;
    if (bmi >= 17 && bmi < 18.5) return BmiRange.mildThinness.value;
    if (bmi >= 18.5 && bmi < 25) return BmiRange.normal.value;
    if (bmi >= 25 && bmi < 30) return BmiRange.overweight.value;
    if (bmi >= 30 && bmi < 35) return BmiRange.obese1.value;
    if (bmi >= 35 && bmi < 40) return BmiRange.obese2.value;
    if (bmi >= 40) return BmiRange.obese3.value;

    // Caso o valor nao entre em nenhum classificacao.
    throw RangeError("Param is out of range.");
  }
}
