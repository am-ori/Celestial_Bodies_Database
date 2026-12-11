# Celestial_Bodies_Database

This project is part of the freeCodeCamp curriculum, built to practice SQL queries with PostgreSQL. The columns and the data were suggested by Claude. Values such as distances, diameters and orbital periods are rounded and approximate.

## Tables

| Table | Description |
|---|---|
| `galaxy` | Galaxies, such as the Milky Way and Andromeda |
| `star` | Stars, each linked to a galaxy |
| `planet` | Planets, each linked to a star |
| `moon` | Moons, each linked to a planet |
| `dwarf_planet` | Dwarf planets, each linked to a star |

## Concepts practiced

- Creating tables with `CREATE TABLE`
- Primary keys with `SERIAL` and foreign keys with `REFERENCES`
- Data types: `INT`, `NUMERIC`, `VARCHAR`, `TEXT` and `BOOLEAN`
- Constraints: `NOT NULL` and `UNIQUE`
- Inserting data with `INSERT INTO`
- Modeling one-to-many relationships (galaxy → star → planet → moon)
