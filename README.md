# UK Road Safety Data Warehouse (2021–2025)

An end-to-end business intelligence project on **2.1 million police-reported road collision records** for Great Britain: a SQL Server data warehouse loaded with **SSIS**, a **SSAS Tabular** semantic model, and a four-page **Power BI** dashboard.

![Overview dashboard]([docs/images/Screenshot 2026-12-02 164951.png]<img width="1013" height="810" alt="image" src="https://github.com/user-attachments/assets/739d1ebe-b73a-4c92-bf21-166d174ffd89" />
)

## Contents

- [Project summary](#project-summary)
- [Architecture](#architecture)
- [Dataset](#dataset)
- [Data model](#data-model)
- [Repository structure](#repository-structure)
- [How to run the project](#how-to-run-the-project)
- [The dashboard](#the-dashboard)
- [Key design decisions](#key-design-decisions)
- [Data quality findings](#data-quality-findings)
- [Limitations and next steps](#limitations-and-next-steps)
- [Skills demonstrated](#skills-demonstrated)
- [Author](#author)

## Project summary

The Department for Transport (DfT) publishes every injury road collision reported to the police (the STATS19 data). The goal of this project is to turn the raw CSV files into a clean, tested warehouse and a report that answers practical questions, for example:

- How have collisions and casualties changed between 2021 and 2025?
- Which times of day, road conditions, speed limits and junction types are the most dangerous?
- Who is injured (age, sex, casualty type), and how do deprivation and e-scooters feature?
- Which vehicle types, manoeuvres and driver groups are involved?

| | |
|---|---|
| Source rows | 513,801 collisions · 937,265 vehicles · 652,821 casualties |
| Warehouse | 3 fact tables and 14 dimensions in a star schema |
| ETL | 6 SSIS packages (ODS, staging, 11 dimension loads, 3 fact loads) |
| Semantic model | SSAS Tabular: 19 tables, 18 relationships, 23 measures |
| Report | Power BI (DirectQuery on the SSAS model), 4 pages |

## Architecture

```
CSV files ──► ods ──► stg ──► dwh (star schema) ──► SSAS Tabular ──► Power BI
(3 DfT files)  raw    typed    14 dimensions            23 measures       4 pages
               copy   and      3 facts
                      cleaned
                              ref  = code lists (labels for every code)
                              etl  = reject table for failed dimension lookups
```

| Schema | Purpose |
|---|---|
| `ods` | Raw copy of the three CSV files (all columns text) |
| `ref` | DfT code lists (1,771 code-to-label rows) used to label every coded value |
| `stg` | Typed and cleaned tables (31, 23 and 19 columns) |
| `dwh` | Star schema: dimensions and facts |
| `etl` | `lookup_reject`: audit of fact rows with a dimension value that was not found |

## Dataset

- **Source:** DfT Road Safety Open Data (STATS19), “last 5 years” files for collisions, vehicles and casualties, plus the data guide (code lists) and the severity-adjustment guidance. Search for “Road Safety Data” on [data.gov.uk](https://www.data.gov.uk/).
- **Licence:** published under the Open Government Licence. Contains public sector information licensed under the Open Government Licence. Please attribute DfT if you reuse the data.
- **The CSV files are not stored in this repository.** See [`data/README.md`](data/README.md) for the file names and where to put them.

| File | Rows | Columns | Grain |
|---|---|---|---|
| collision | 513,801 | 44 | one row per collision |
| vehicle | 937,265 | 32 | one row per vehicle in a collision |
| casualty | 652,821 | 24 | one row per casualty |

## Data model

Three fact tables, one for each grain, so that no measure is counted twice:

| Fact | Grain | Main measures |
|---|---|---|
| `fact_collision` | one collision | collision count, vehicles, casualties, adjusted severity probabilities |
| `fact_vehicle` | one vehicle in a collision | vehicle count, driver age, vehicle age |
| `fact_casualty` | one casualty | casualty count, casualty age, adjusted severity probabilities |

Dimensions: date, time, location, road, junction, conditions, severity, enhanced severity, deprivation, vehicle, driver, vehicle movement, vehicle impact and casualty.

![Physical model of fact_collision](docs/images/phys_collision.png)

More diagrams (conceptual model, the three stars and the physical model of every fact) are in the [documentation](docs/).

## Repository structure

```
.
├── README.md
├── docs/                   Project documentation (Word) and images
├── data/                   Instructions for the CSV files (the files are not included)
├── sql/                    Table definitions, fixed rows, check and repair scripts (run in order)
├── ssis/UkRoads/           SSIS project: 6 packages
├── ssas/UkRoadsModel/      SSAS Tabular project
└── powerbi/                Dashboard (.pbix), theme and screenshots
```

### SQL scripts

| Script | Purpose |
|---|---|
| `01_ref_code_list.sql` | `ref.code_list` with the DfT code-to-label rows |
| `02_ref_code_conversion.sql` | 2011-to-2024 code conversion table (documentation and checks) |
| `03_stg_tables.sql` | Staging tables (structure only) |
| `04_stg_post_load.sql` | Row count, date and orphan checks after the staging load |
| `05_dwh_tables.sql` | Dimensions and facts with primary, foreign and unique keys |
| `06_dwh_fixed_rows.sql` | Fixed dimension rows and the Unknown member of every dimension |
| `07_final_checks.sql` | 52 reconciliation checks with expected values (every line should say OK) |
| `08_dim_labels_check_and_repair.sql` | Checks that every dimension name equals its label, and repairs wrong names |
| `09_etl_reject_table.sql` | `etl.lookup_reject` and its summary view |

### SSIS packages

| Package | Content |
|---|---|
| `00_ods.dtsx` | Loads the three CSV files into `ods` |
| `01_stg.collision.dtsx`, `02_stg.vehicle.dtsx`, `03_stg.casualty.dtsx` | `ods` to `stg`: trimming, blank and unknown handling, type conversion |
| `04_dwh_dimensions.dtsx` | Sequence container with the 11 dimension data flows |
| `05_dwh_facts.dtsx` | The three fact data flows with lookup rejects |

## How to run the project

**Prerequisites:** SQL Server (with a database named `UkRoadsDB`), Visual Studio with the *SQL Server Integration Services Projects* and *Analysis Services Projects* extensions, an SSAS instance in Tabular mode, and Power BI Desktop.

1. **Get the data.** Download the three “last 5 years” CSV files and put them in a folder (see `data/README.md`).
2. **Create the database objects.** In SSMS run `01`, `02`, `03`, `05`, `06` and `09` from the `sql/` folder.
3. **Open the SSIS project** (`ssis/UkRoads`). Update the three flat-file connection managers (`collisionCSV`, `vehicleCSV`, `casualtyCSV`) to your folder, and the database connection to your server.
4. **Run the packages in order:** `00_ods`, `01_stg.collision`, `02_stg.vehicle`, `03_stg.casualty`, then `04_dwh_dimensions`, then `05_dwh_facts`.
5. **Check the result.** Run `04_stg_post_load.sql` after the staging load and `07_final_checks.sql` at the end. `SELECT * FROM etl.lookup_reject` should return no rows.
6. **Deploy and process the SSAS model** (`ssas/UkRoadsModel`) to your Tabular instance.
7. **Open the Power BI file** (`powerbi/`), point the connection to your SSAS database, and refresh.

Load order matters: **staging first, then dimensions, then facts.** A dimension built before staging is complete misses combinations without raising an error.

## The dashboard

Four pages with one shared layout: header, six KPI cards, a page navigator, slicers (year plus one page-specific slicer) and rows of visuals.

| Page | Focus |
|---|---|
| Overview | Totals, trend by year, severity split, weekday and month heat map, police forces, reported vs adjusted serious casualties |
| Collision analysis | Time of day, junction types, urban vs rural, severity by light, weather and road surface |
| Casualty analysis | Age and sex, casualty class and type, deprivation, e-scooters |
| Vehicle analysis | Vehicle types, driver age and sex, propulsion, manoeuvres, point of impact, journey purpose |

| | |
|---|---|
| ![Collision analysis](<img width="1015" height="803" alt="image" src="https://github.com/user-attachments/assets/8828953f-575d-4bd1-a85a-59d001e7b550" />
) | ![Casualty analysis](<img width="782" height="798" alt="image" src="https://github.com/user-attachments/assets/eb6cb3b6-de00-4be4-bdc0-9050bf7eb629" />
) |
| ![Vehicle analysis](<img width="787" height="812" alt="image" src="https://github.com/user-attachments/assets/b529cf6f-647f-4e0a-879d-017c51635f53" />
) | ![Overview](<img width="1013" height="810" alt="image" src="https://github.com/user-attachments/assets/e719b6fa-b913-4cae-8eb1-ef626f4ac809" />
) |

Headline figures: **514K collisions, 653K casualties, 937K vehicles**, of which 8,033 casualties were fatal. 21.0% of casualties were fatal or serious, and 60.1% of collisions were recorded on an injury-based reporting system.

## Key design decisions

- **Star schema with three facts.** One fact for each grain (collision, vehicle, casualty) avoids double counting. Vehicle and casualty facts link back to the collision fact through `collision_index`.
- **Unknown member in every dimension.** Source values `-1` (missing) and `99` (unknown) map to a dimension row with key `-1` and the label “Unknown”, so no fact has a NULL key.
- **Codes and names both stored.** The code is the natural key from the source; the name is for display. Labels are not safe keys: several codes can share a label, and labels can change.
- **Labels are mapped in the warehouse, not in staging.** The label lookups run on the distinct combinations only (for example 787 rows for the location dimension), not on 2.1 million fact rows, and staging stays comparable with the source files.
- **Lookup rejects.** If a fact row has a dimension value that is not in the dimension yet, the row is not loaded and is written to `etl.lookup_reject` with the codes that were not found. New values are therefore visible, not silently turned into “Unknown”. After the dimension is updated, the facts are loaded again.
- **Dimensions are loaded separately from the facts.** The “already loaded?” lookup makes the dimension package safe to run again, so it only needs to run at the first load and when new values appear.
- **Role-playing dimensions in SSAS.** Severity and deprivation each have a separate copy for the collision, casualty and driver roles, so no model has two filter paths.
- **Adjusted severity.** Police forces record severity in two different ways, so the report offers the DfT adjusted measures next to the reported ones.

## Data quality findings

Profiling the raw files before modelling found:

- Keys are unique, there are no orphan vehicles or casualties, and the vehicle and casualty counts in each collision match the child tables exactly.
- Missing data is coded `-1` (and `99`), not NULL. For example, the driver age is unknown for 15.2% of vehicles and the vehicle age for 38.8%.
- `local_authority_district` is `-1` in 99.96% of rows, so the ONS district code is used for the local authority.
- The “historic” code columns (2011 specification) are filled only where the police supplied data that way; DfT has already converted every row into the current columns, so they were dropped.
- The DfT data guide has errors: one casualty type is listed under the wrong code, and nine ONS codes present in the data are missing from the guide.
- The share of collisions on an injury-based reporting system rises from 49.6% (2021) to 86.5% (2025), which affects how serious and slight counts can be compared over time.

## Limitations and next steps

- The fact tables are rebuilt from staging on each run. An incremental pattern (a lookup on the fact’s own key to skip rows already loaded) is described in the documentation, and is a natural next step.
- `dim_date` is built from the data, so a new year requires running the dimension package first.
- Deprivation (IMD) is unknown for 21% of drivers and 11% of casualties.
- Whether the 2025 figures are provisional should be confirmed against the DfT release notes.
- Possible extensions: a master package with scheduling, SSIS logging, and a row-level security layer on the model.

## Skills demonstrated

SQL Server (schemas, constraints, check queries) · ETL design and SSIS (Derived Column, Lookup, Aggregate, Conditional Split, error handling) · dimensional modelling (star schema, surrogate keys, Unknown members, role-playing dimensions) · data profiling and data quality · SSAS Tabular and DAX (relationships, calculated columns, measures, hierarchies) · Power BI (DirectQuery, page navigation, report design) · technical documentation.

## Author

**[Your name]**
[LinkedIn](https://www.linkedin.com/in/your-profile) · [Email](mailto:your.email@example.com)

*Data: Department for Transport, Road Safety Data (STATS19), Open Government Licence.*
