# External funding for privately held AI companies raising above $1.5 million - Data package

This data package contains the data that powers the chart ["External funding for privately held AI companies raising above $1.5 million"](https://ourworldindata.org/grapher/private-investment-in-artificial-intelligence?v=1&csvType=full&useColumnShortNames=false) on the Our World in Data website. It was downloaded on December 10, 2026.

### Active Filters

A filtered subset of the full data was downloaded. The following filters were applied:

## CSV structure

Each row is an observation for an entity (usually a country or region) at a timepoint.

- "Entity" — the name of the entity, e.g. "United States".
- "Code" — our internal entity code. For most countries this is the [ISO alpha-3](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-3) code, e.g. "USA"; historical and other non-standard entities get a custom code.
- "Year" or "Day" — the timepoint. Annual data has a "Year" column holding an integer year; otherwise a "Day" column holds a date string in the form "YYYY-MM-DD".
- The final column is the data column — the time series that powers the chart. Downloaded with the "full data" option it corresponds to the time series below; with "only selected data visible in the chart" it is transformed depending on the chart type, so the correspondence may be less direct.


## Metadata.json structure

The .metadata.json file contains metadata about the data package. The "charts" key contains information to recreate the chart, like the title, subtitle etc. The "columns" key contains information about each of the columns in the csv, like the unit, timespan covered, citation for the data etc.

## How we process data at Our World in Data

Our World in Data is almost never the original producer of the data - almost all of the data we use has been compiled by others. If you want to re-use data, it is your responsibility to ensure that you adhere to the sources' license and to credit them correctly. Please note that a single time series may have more than one source - e.g. when we stitch together data from different time periods by different producers or when we calculate per capita metrics using population data from a second source.

Preparing this data involves several processing steps. Depending on the data, this can include standardizing country names and world region definitions, converting units, calculating derived indicators such as per capita measures, as well as adding or adapting metadata such as the name or the description given to an indicator.
[Read about our data pipeline](https://docs.owid.io/projects/etl/).

## Detailed information about the data


### Private investment in AI by region
Money put into privately held AI companies that raised more than $1.5 million from private investors. This excludes publicly traded companies (e.g., Big Tech companies) and companies’ internal spending, such as R&D or infrastructure. Expressed in US dollars, adjusted for inflation.
Last updated: April 20, 2026  
Next expected update: April 2027  
Date range: 2013–2025  
Unit: constant 2021 US$  
Source: Quid via AI Index Report (2026); U.S. Bureau of Labor Statistics (2026) – with major processing by Our World in Data  

#### How to cite this data

Quid via AI Index Report (2026); U.S. Bureau of Labor Statistics (2026) – with major processing by Our World in Data

#### What you should know about this data
- This data focuses on external private-market investment, such as venture-capital and private-equity deals.
- It does not include internal corporate R&D, capital expenditure (CapEx), or public-sector funding. Publicly traded companies, including large tech firms, are excluded.
- Because this data covers only one form of financing, it underestimates total global spending on AI.
- Large single deals can cause spikes in specific years. Broader economic conditions (interest rates, investor sentiment) can also drive changes that are not specific to AI.
- AI firms are identified by the source based on keywords and industry tags; some misclassification is possible.

#### Notes on our processing step for this indicator
- Reporting a time series of AI investments in nominal prices would make it difficult to compare observations across time. To make these comparisons possible, one has to take into account that prices change (inflation).
- It is not obvious how to adjust this time series for inflation, and our team discussed the best solutions at our disposal.
- It would be straightforward to adjust the time series for price changes if we knew the prices of the specific goods and services purchased through these investments. This would make it possible to calculate a volume measure of AI investments and tell us how much these investments bought. But such a metric is not available. While a comprehensive price index is not available, we know that the cost of some crucial AI technology has fallen rapidly in price.
- In the absence of a comprehensive price index that captures the price of AI-specific goods and services, one has to rely on one of the available metrics for the price of a bundle of goods and services. Ultimately, we decided to use the US Consumer Price Index (CPI).
- The US CPI does not provide us with a volume measure of AI goods and services, but it does capture the opportunity costs of these investments. The inflation adjustment of this time series of AI investments, therefore, lets us understand the size of these investments relative to whatever else these sums of money could have purchased.


## Sources

These are the sources behind the data in this package. Each time series above names the ones it draws on in its citation.

### AI Index Report

The AI Index Report tracks, collates, distills, and visualizes data related to artificial intelligence (AI). The mission is to provide unbiased, rigorously vetted, broadly sourced data to enable policymakers, researchers, executives, journalists, and the general public to develop a more thorough and nuanced understanding of the complex field of AI.

Producer: AI Index Report  
Published: 2026-04-13  
Retrieved on: 2026-04-20  
Retrieved from: https://hai.stanford.edu/assets/files/ai_index_report_2026.pdf  
License: CC BY-ND 4.0 (https://hai.stanford.edu/assets/files/ai_index_report_2026.pdf)  

Citation: Sha Sajadieh, Loredana Fattorini, Raymond Perrault, Yolanda Gil, Vanessa Parli, Lapo Santarlasci, Juan Pava, Nestor Maslej, Russ Altman, Erik Brynjolfsson, Carla Brodley, Jack Clark, Virginia Dignum, Vipin Kumar, James Landay, Terah Lyons, James Manyika, Juan Carlos Niebles, Yoav Shoham, Elham Tabassi, Russell Wald, Toby Walsh, Dan Weld. “The AI Index 2026 Annual Report,” AI Index Steering Committee, Institute for Human-Centered AI, Stanford University, Stanford, CA, April 2026.

### U.S. Bureau of Labor Statistics – US consumer prices

The Bureau of Labor Statistics reports the monthly Consumer Price Index (CPI) of individual goods and services for urban consumers at the national, city, and state levels. CPI is presented on an annual basis, which we have derived as the average of the monthly CPIs in a given year.

Producer: U.S. Bureau of Labor Statistics  
Published: 2026  
Retrieved on: 2026-03-20  
Retrieved from: https://www.bls.gov/data/tools.htm  
License: Public domain (https://www.bls.gov/opub/copyright-information.htm)  

Citation: U.S. Bureau of Labor Statistics

    