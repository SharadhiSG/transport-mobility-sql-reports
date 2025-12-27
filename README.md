# Transport Mobility SQL Reports

SQL queries crafted to solve city-level transportation business analytics requests including:
- Fare and trip summary
- Target vs actual trip performance
- Repeat passenger trip frequency distribution
- Top/Bottom cities by new passengers
- Highest revenue month per city
- Repeat passenger rate analysis (monthly + overall)

## Databases
- `targets_db`
- `trips_db`

## Reports Covered
1. **City-Level Fare and Trip Summary**
2. **Monthly Target Performance Analysis**
3. **City-Level Repeat Passenger Trip Frequency**
4. **Top 3 & Bottom 3 Cities by New Passengers**
5. **Highest Revenue Month per City & % Contribution**
6. **Repeat Passenger Rate Analysis (Monthly & Overall)**

## Folder Structure
All queries are stored under the `/sql` directory as standalone `.sql` files for readability and reuse.

## How to Run
Open MySQL Workbench and execute the queries using the connected local server instance.

## Notes
Queries include safeguards such as `NULLIF` to avoid division errors and are optimized for aggregation-level reporting rather than raw row exports.

---

Happy analyzing! 🚀
