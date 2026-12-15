using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.PropertyTaxRates
{
    /// <summary>
    /// Query options for the Property Tax Rates API
    /// </summary>
    public class PropertyTaxRatesQueryOptions
    {
        /// <summary>
        /// County name, with or without County, Parish or Borough (Cook, Orleans Parish, St. Louis city). Needs state
        /// </summary>
        [JsonProperty("county")]
        public string County { get; set; }

        /// <summary>
        /// Two-letter state code or state name, used with county
        /// </summary>
        [JsonProperty("state")]
        public string State { get; set; }

        /// <summary>
        /// Five-digit county FIPS code
        /// </summary>
        [JsonProperty("fips")]
        public string Fips { get; set; }

        /// <summary>
        /// Five-digit US ZIP code or ZIP+4; resolves to the county holding most of the ZIP's land
        /// </summary>
        [JsonProperty("zip")]
        public string Zip { get; set; }
    }
}
