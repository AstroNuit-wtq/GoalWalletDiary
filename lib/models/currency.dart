enum AppCurrency {
  rub,
  usd,
  eur;

  String get code {
    switch (this) {
      case AppCurrency.rub:
        return 'RUB';
      case AppCurrency.usd:
        return 'USD';
      case AppCurrency.eur:
        return 'EUR';
    }
  }

  String get symbol {
    switch (this) {
      case AppCurrency.rub:
        return '₽';
      case AppCurrency.usd:
        return '\\$';
      case AppCurrency.eur:
        return '€';
    }
  }

  String get nameRu {
    switch (this) {
      case AppCurrency.rub:
        return 'Рубли';
      case AppCurrency.usd:
        return 'Доллары';
      case AppCurrency.eur:
        return 'Евро';
    }
  }
}
