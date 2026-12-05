enum TemperatureUnit {
  celsius('C'),
  fahrenheit('F');

  const TemperatureUnit(this.symbol);

  final String symbol;

  double convertFromCelsius(double temperature) {
    return switch (this) {
      TemperatureUnit.celsius => temperature,
      TemperatureUnit.fahrenheit => temperature * 9 / 5 + 32,
    };
  }

  String format(double temperatureInCelsius) {
    return '${convertFromCelsius(temperatureInCelsius).round()}°$symbol';
  }
}
