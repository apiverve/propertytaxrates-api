# Property Tax Rates API - Dart/Flutter Client

Property Tax Rates is a property tax rate API that returns the effective property tax rate for about 3,200 US counties and Puerto Rico municipios from US Census data. Look up a county by name and state, by FIPS code or by ZIP code and get its effective rate, while paid plans add the median real estate taxes paid (with and without a mortgage), the median home value, the state and national average rates, and the county's national and in-state rank and percentile.

[![pub package](https://img.shields.io/pub/v/apiverve_propertytaxrates.svg)](https://pub.dev/packages/apiverve_propertytaxrates)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Property Tax Rates API](https://apiverve.com/marketplace/propertytaxrates?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_propertytaxrates: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_propertytaxrates/apiverve_propertytaxrates.dart';

void main() async {
  final client = PropertytaxratesClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'county': 'Cook',
      'state': 'IL',
      'fips': '17031',
      'zip': '60601'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "county": "Cook County",
    "state": "Illinois",
    "stateCode": "IL",
    "fips": "17031",
    "effectiveTaxRate": 1.91,
    "rateIsLowerBound": false,
    "acsYear": 2024,
    "medianTaxesPaid": 6191,
    "medianTaxesWithMortgage": 6502,
    "medianTaxesWithoutMortgage": 5638,
    "medianHomeValue": 324500,
    "taxesTopCoded": false,
    "homeValueTopCoded": false,
    "stateAverageRate": 2.01,
    "stateMedianTaxesPaid": 5298,
    "stateMedianHomeValue": 263300,
    "nationalAverageRate": 0.94,
    "nationalRank": 111,
    "nationalPercentile": 96.5,
    "countiesRanked": 3207,
    "stateRank": 41,
    "stateCountiesRanked": 102
  }
}
```

## API Reference

- **API Home:** [Property Tax Rates API](https://apiverve.com/marketplace/propertytaxrates?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/propertytaxrates](https://docs.apiverve.com/ref/propertytaxrates?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
