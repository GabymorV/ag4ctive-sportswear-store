<div align="center">

# Tienda AG.4CTIVE

**Tienda en línea de ropa deportiva para mujer con un asistente de recomendaciones personalizadas.**

[Read in English](README.md)

![Estado](https://img.shields.io/badge/estado-en%20desarrollo-AD1457)
![React](https://img.shields.io/badge/React-TypeScript-3178C6?logo=react&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind%20CSS-06B6D4?logo=tailwindcss&logoColor=white)
![FastAPI](https://img.shields.io/badge/FastAPI-Python-009688?logo=fastapi&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)

</div>

## Acerca del proyecto

AG.4CTIVE es un emprendimiento real de ropa deportiva en Colombia. Este proyecto es su tienda en línea: las clientas ven el catálogo, reciben sugerencias de un asistente según lo que entrenan, sus colores favoritos y su presupuesto, y hacen el pedido por WhatsApp.

También es un proyecto full stack de portafolio, construido paso a paso con metodología ágil.

## Funcionalidades

- [ ] Catálogo con filtros por categoría, colores, tallas y disponibilidad
- [ ] Asistente de recomendaciones (primero por reglas, luego agente de IA)
- [ ] Pedido por WhatsApp con el mensaje ya escrito
- [ ] Back-office para la dueña (login + roles): productos, entradas, ventas con apartados, abonos y anulaciones, inventario, kits, precios, configuración y dashboard
- [ ] PostgreSQL como única fuente de la verdad, con migración única desde la planilla del negocio
- [ ] Seguridad desde el diseño: controles OWASP Top 10, contraseñas cifradas, sesiones HttpOnly, validaciones y registro de auditoría
- [ ] Agente de IA con herramientas: buscar productos, ver stock y armar el pedido

## Arquitectura

```mermaid
flowchart TB
    shopper(["Clienta"])
    owner(["Dueña de la tienda (admin)"])

    subgraph frontend["Apps de frontend"]
        store["Tienda · store/<br/>catálogo, filtros, asistente"]
        admin["Back-office · admin/<br/>login, dashboard, módulos"]
    end

    subgraph platform["Backend · backend/ (FastAPI)"]
        api["Rutas de la API<br/>validación con Pydantic"]
        auth["Autenticación y roles<br/>admin, vendedora (futuro)"]
        services["Servicios<br/>reglas del negocio, transacciones"]
        repos["Repositorios<br/>SQLAlchemy"]
    end

    db[("PostgreSQL<br/>única fuente de la verdad")]
    wa["WhatsApp"]
    sheet["Planilla del negocio<br/>(anterior)"]

    shopper -->|ve el catálogo| store
    store -->|envía el pedido escrito| wa
    store -->|lee solo datos públicos| api
    owner -->|inicia sesión| admin
    admin -->|crea y actualiza registros| api
    api --> auth
    api --> services
    services --> repos
    repos --> db
    sheet -.->|migración única| db
```

- **La tienda** solo lee datos públicos (productos, colores, tallas, disponibilidad). Costos y márgenes nunca salen del back-office.
- **El back-office** reemplaza la planilla módulo por módulo: Dashboard, Productos, Entradas, Ventas, Inventario, Kits, Precios y Configuración.
- **Capas:** rutas → servicios → repositorios → base de datos. Las reglas del negocio viven en los servicios, así cada cambio se valida y se guarda en una sola transacción.
- **Monorepo:** `store/`, `admin/` y `backend/` viven en este repositorio.

## Tecnologías

| Capa | Tecnología |
| --- | --- |
| Frontend | React, TypeScript, Vite, Tailwind CSS |
| Backend | Python, FastAPI |
| Base de datos | PostgreSQL |
| Entorno de desarrollo | Docker Compose |
| Pruebas e integración continua | pytest, GitHub Actions |
| Publicación | Vercel (frontend) |
| Diseño | Figma |

## Hoja de ruta

| Versión | Alcance | Fecha estimada |
| --- | --- | --- |
| v1.0 | Tienda publicada: catálogo, asistente y pedidos por WhatsApp | Ene 2027 |
| v2.0 | Full stack: backend FastAPI, PostgreSQL, pruebas y asistente de recomendaciones | Feb 2027 |
| v3.0 | Back-office que reemplaza la planilla, migración de datos, auditoría de seguridad y agente de IA | May 2027 |

El trabajo se planea en sprints semanales en el tablero del proyecto.

## Cómo ejecutarlo

Las instrucciones de instalación se agregarán con la primera versión.

## Autora

Desarrollado por **Anny** · [GitHub](https://github.com/GabymorV)

## Licencia

El código fuente está bajo la [Licencia MIT](LICENSE).

El nombre AG.4CTIVE, el logo, las fotos de los productos y demás elementos de la marca no están incluidos en esta licencia. Son propiedad de la marca AG.4CTIVE y no pueden usarse sin permiso.
