# Property Tax Rates API - PHP Package

Property Tax Rates is a property tax rate API that returns the effective property tax rate for about 3,200 US counties and Puerto Rico municipios from US Census data. Look up a county by name and state, by FIPS code or by ZIP code and get its effective rate, while paid plans add the median real estate taxes paid (with and without a mortgage), the median home value, the state and national average rates, and the county's national and in-state rank and percentile.

## Installation

Install via Composer:

```bash
composer require apiverve/propertytaxrates
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Propertytaxrates\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'county' => 'Cook',
    'state' => 'IL',
    'fips' => '17031',
    'zip' => '60601'
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Propertytaxrates\Client;
use APIVerve\Propertytaxrates\Exceptions\APIException;
use APIVerve\Propertytaxrates\Exceptions\ValidationException;

try {
    $response = $client->execute(['county' => 'Cook', 'state' => 'IL', 'fips' => '17031', 'zip' => '60601']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/propertytaxrates?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/propertytaxrates?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/propertytaxrates?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
