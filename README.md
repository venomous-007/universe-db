# Universe Database

A PostgreSQL database modeling celestial bodies: galaxies, stars, planets, and moons.

## Structure
- `galaxy` — galaxies, linked to a cluster
- `star` — stars, each belonging to a galaxy
- `planet` — planets, each orbiting a star
- `moon` — moons, each orbiting a planet
- `cluster` — galaxy clusters

## How to load
```bash
psql -U your_username -f universe.sql
```
This dump includes `CREATE DATABASE` and `DROP`/`CREATE` statements, so it can be run directly without manually creating the database first.
