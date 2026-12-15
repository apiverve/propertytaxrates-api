declare module '@apiverve/propertytaxrates' {
  export interface propertytaxratesOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface propertytaxratesResponse {
    status: string;
    error: string | null;
    data: PropertyTaxRatesData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface PropertyTaxRatesData {
      county:                     null | string;
      state:                      null | string;
      stateCode:                  null | string;
      fips:                       null | string;
      effectiveTaxRate:           number | null;
      rateIsLowerBound:           boolean | null;
      acsYear:                    number | null;
      medianTaxesPaid:            number | null;
      medianTaxesWithMortgage:    number | null;
      medianTaxesWithoutMortgage: number | null;
      medianHomeValue:            number | null;
      taxesTopCoded:              boolean | null;
      homeValueTopCoded:          boolean | null;
      stateAverageRate:           number | null;
      stateMedianTaxesPaid:       number | null;
      stateMedianHomeValue:       number | null;
      nationalAverageRate:        number | null;
      nationalRank:               number | null;
      nationalPercentile:         number | null;
      countiesRanked:             number | null;
      stateRank:                  number | null;
      stateCountiesRanked:        number | null;
  }

  export default class propertytaxratesWrapper {
    constructor(options: propertytaxratesOptions);

    execute(callback: (error: any, data: propertytaxratesResponse | null) => void): Promise<propertytaxratesResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: propertytaxratesResponse | null) => void): Promise<propertytaxratesResponse>;
    execute(query?: Record<string, any>): Promise<propertytaxratesResponse>;
  }
}
