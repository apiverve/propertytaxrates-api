# Property Tax Rates API - Ruby Gem

Property Tax Rates is a property tax rate API that returns the effective property tax rate for about 3,200 US counties and Puerto Rico municipios from US Census data. Look up a county by name and state, by FIPS code or by ZIP code and get its effective rate, while paid plans add the median real estate taxes paid (with and without a mortgage), the median home value, the state and national average rates, and the county's national and in-state rank and percentile.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_propertytaxrates'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_propertytaxrates
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_propertytaxrates'

# Initialize the client
client = APIVerve::Propertytaxrates::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  county: "Cook",
  state: "IL",
  fips: "17031",
  zip: "60601"
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ county: "Cook", state: "IL", fips: "17031", zip: "60601" })
  puts response["data"]
rescue APIVerve::Propertytaxrates::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Propertytaxrates::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Propertytaxrates::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/propertytaxrates?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/propertytaxrates?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/propertytaxrates?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
