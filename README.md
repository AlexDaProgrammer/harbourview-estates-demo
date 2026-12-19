# HarbourView Estates – Demo

A small web front end for the [HarbourView Estates database](https://github.com/AlexDaProgrammer/harbourview-estates-db), a PostgreSQL group coursework project.

There is no server. [PGlite](https://pglite.dev) runs PostgreSQL inside the browser, and the page loads the project's own schema and sample data into it.

## What it shows

- **Overview:** listings, clients, viewings and repairs, plus a summary of each branch
- **Properties:** filter the listings and open one to see its price changes, viewings, offers and maintenance
- **Queries:** the four business queries from the coursework, with an editor for running your own SQL

## Running it

```
python -m http.server 8078
```

Then open http://localhost:8078. It needs an internet connection the first time, to download PGlite.

## Files

| Path | What it is |
|---|---|
| `index.html`, `style.css`, `app.js` | The page |
| `db/schema.sql` | Tables and constraints |
| `db/seed.sql` | Sample data (made up) |
| `db/queries/` | The four business queries |

## Team

The database was designed and built by [@AlexDaProgrammer](https://github.com/AlexDaProgrammer), [@thisrayzixv](https://github.com/thisrayzixv) and [@Zk782](https://github.com/Zk782).

## Copyright

© 2026 [@AlexDaProgrammer](https://github.com/AlexDaProgrammer), [@thisrayzixv](https://github.com/thisrayzixv) and [@Zk782](https://github.com/Zk782). All rights reserved in our original work. This project is public for viewing only. Please don't copy, reuse or submit any part of it without our permission.
