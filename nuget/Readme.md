Property Tax Rates API
============

Property Tax Rates is a property tax rate API that returns the effective property tax rate for about 3,200 US counties and Puerto Rico municipios from US Census data. Look up a county by name and state, by FIPS code or by ZIP code and get its effective rate, while paid plans add the median real estate taxes paid (with and without a mortgage), the median home value, the state and national average rates, and the county's national and in-state rank and percentile.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.PropertyTaxRates.svg)](https://www.nuget.org/packages/APIVerve.API.PropertyTaxRates)

This is a .NET wrapper for the [Property Tax Rates API](https://apiverve.com/marketplace/propertytaxrates?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.PropertyTaxRates
```

Using the Package Manager:
```
nuget install APIVerve.API.PropertyTaxRates
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.PropertyTaxRates
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.PropertyTaxRates"
5. Click on the APIVerve.API.PropertyTaxRates package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the Property Tax Rates API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.PropertyTaxRates;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PropertyTaxRatesQueryOptions {
            County = "Cook",
            State = "IL",
            Fips = "17031",
            Zip = "60601"
        };

        // Make the API call
        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                // Access response data using the strongly-typed ResponseObj properties
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Exception: {ex.Message}");
        }
    }
}
```

---

## Usage

The Property Tax Rates API documentation is found here: [https://docs.apiverve.com/ref/propertytaxrates](https://docs.apiverve.com/ref/propertytaxrates?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
Property Tax Rates API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PropertyTaxRates;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PropertyTaxRatesQueryOptions {
            County = "Cook",
            State = "IL",
            Fips = "17031",
            Zip = "60601"
        };

        var response = await apiClient.ExecuteAsync(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

### Synchronous Usage

If you need to use synchronous code, you can use the `Execute` method:

```csharp
using System;
using APIVerve.API.PropertyTaxRates;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PropertyTaxRatesQueryOptions {
            County = "Cook",
            State = "IL",
            Fips = "17031",
            Zip = "60601"
        };

        var response = apiClient.Execute(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

---

## Error Handling

The API client provides comprehensive error handling. Here are some examples:

### Handling API Errors

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PropertyTaxRates;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]");

        var queryOptions = new PropertyTaxRatesQueryOptions {
            County = "Cook",
            State = "IL",
            Fips = "17031",
            Zip = "60601"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            // Check for API-level errors
            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
                Console.WriteLine($"Status: {response.Status}");
                return;
            }

            // Success - use the data
            Console.WriteLine("Request successful!");
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
        catch (ArgumentException ex)
        {
            // Invalid API key or parameters
            Console.WriteLine($"Invalid argument: {ex.Message}");
        }
        catch (System.Net.Http.HttpRequestException ex)
        {
            // Network or HTTP errors
            Console.WriteLine($"Network error: {ex.Message}");
        }
        catch (Exception ex)
        {
            // Other errors
            Console.WriteLine($"Unexpected error: {ex.Message}");
        }
    }
}
```

### Comprehensive Error Handling with Retry Logic

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.PropertyTaxRates;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new PropertyTaxRatesQueryOptions {
            County = "Cook",
            State = "IL",
            Fips = "17031",
            Zip = "60601"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Failed after retries: {ex.Message}");
        }
    }
}
```

---

## Advanced Features

### Custom Headers

Add custom headers to your requests:

```csharp
var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new PropertyTaxRatesQueryOptions {
    County = "Cook",
    State = "IL",
    Fips = "17031",
    Zip = "60601"
};

var response = await apiClient.ExecuteAsync(queryOptions);

// Remove a header
apiClient.RemoveCustomHeader("X-Custom-Header");

// Clear all custom headers
apiClient.ClearCustomHeaders();
```

### Request Logging

Enable logging for debugging:

```csharp
var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new PropertyTaxRatesQueryOptions {
    County = "Cook",
    State = "IL",
    Fips = "17031",
    Zip = "60601"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new PropertyTaxRatesQueryOptions {
    County = "Cook",
    State = "IL",
    Fips = "17031",
    Zip = "60601"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new PropertyTaxRatesQueryOptions {
    County = "Cook",
    State = "IL",
    Fips = "17031",
    Zip = "60601"
};

using (var apiClient = new PropertyTaxRatesAPIClient("[YOUR_API_KEY]"))
{
    var response = await apiClient.ExecuteAsync(queryOptions);
    Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
}
// HttpClient is automatically disposed here
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=nuget&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=nuget&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
