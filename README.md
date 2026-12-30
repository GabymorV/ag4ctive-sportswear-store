<div align="center">

# AG.4CTIVE Store

**Women's activewear e-commerce with a personalized product recommendation assistant.**

[Leer en español](README.es.md)

![Status](https://img.shields.io/badge/status-in%20development-AD1457)
![React](https://img.shields.io/badge/React-TypeScript-3178C6?logo=react&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind%20CSS-06B6D4?logo=tailwindcss&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-Python-009688?logo=fastapi&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)

</div>

## About

AG.4CTIVE is a real, small activewear business in Colombia. This project is its online store: customers browse the catalog, get product suggestions from an assistant based on their training style, color preferences and budget, and place orders through WhatsApp.

It is also a full stack portfolio project, built step by step with an agile workflow.

## Features

- [ ] Product catalog with category filters, colors, sizes and availability
- [ ] Recommendation assistant (rule-based first, AI agent later)
- [ ] Order through WhatsApp with a pre-filled message
- [ ] Back-office for the owner (login + roles): products, stock entries, sales with layaways, payments and cancellations, inventory, kits, pricing, settings and a dashboard
- [ ] PostgreSQL as the single source of truth, with a one-time migration from the business spreadsheet
- [ ] Security by design: OWASP Top 10 checks, hashed passwords, HttpOnly sessions, validation, audit log
- [ ] AI agent with tools: product search, stock check, order message

## Architecture

```mermaid
flowchart TB
    shopper(["Shopper"])
    owner(["Store owner (admin)"])

    subgraph frontend["Frontend apps"]
        store["Storefront · store/<br/>catalog, filters, assistant"]
        admin["Back-office · admin/<br/>login, dashboard, modules"]
    end

    subgraph platform["Backend · backend/ (FastAPI)"]
        api["API routes<br/>validation with Pydantic"]
        auth["Auth and roles<br/>admin, seller (future)"]
        services["Services<br/>business rules, transactions"]
        repos["Repositories<br/>SQLAlchemy"]
    end

    db[("PostgreSQL<br/>single source of truth")]
    wa["WhatsApp"]
    sheet["Business spreadsheet<br/>(legacy)"]

    shopper -->|browses catalog| store
    store -->|sends prefilled order| wa
    store -->|reads public data only| api
    owner -->|logs in| admin
    admin -->|creates and updates records| api
    api --> auth
    api --> services
    services --> repos
    repos --> db
    sheet -.->|one-time migration| db
```

- **Storefront** only reads public data (products, colors, sizes, stock available). Costs and margins never leave the back-office.
- **Back-office** replaces the spreadsheet module by module: Dashboard, Products, Stock entries, Sales, Inventory, Kits, Pricing and Settings.
- **Layers:** routes → services → repositories → database. Business rules live in services, so every change is validated and saved in a single transaction.
- **Monorepo:** `store/`, `admin/` and `backend/` live in this repository.

## Tech stack

| Layer | Technology |
| --- | --- |
| Frontend | React, TypeScript, Vite, Tailwind CSS |
| Backend | Python, FastAPI |
| Database | PostgreSQL |
| Dev environment | Docker Compose |
| Testing and CI | pytest, GitHub Actions |
| Deployment | Vercel (frontend) |
| Design | Figma |

## Roadmap

| Version | Scope | Target |
| --- | --- | --- |
| v1.0 | Store published: catalog, assistant, WhatsApp orders | Jan 2027 |
| v2.0 | Full stack: FastAPI backend, PostgreSQL, tests, recommendation assistant | Feb 2027 |
| v3.0 | Back-office replacing the spreadsheet, data migration, security audit and AI agent | May 2027 |

Work is planned in weekly sprints on the project board.

## Getting started

Setup instructions will be added with the first release.

## Author

Built by **Anny** · [GitHub](https://github.com/GabymorV)

## License

The source code is licensed under the [MIT License](LICENSE).

The AG.4CTIVE name, logo, product photos and brand assets are not covered by this license. They are the property of the AG.4CTIVE brand and may not be used without permission.
