Prisma Schema: A file where we define our database models, fields, relationships, and configuration.

Prisma Client: An auto-generated, type-safe query builder/API that our backend uses to interact with the database.

Prisma Migration: A system that tracks and applies changes to the database schema when we modify our Prisma models (Track & apply changes).

--- High-level architecture

┌──────────────────────────────┐
│ Backend                      │
│ Node.js + TypeScript         │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│ Prisma                       │
│ ORM                          │
└──────────────┬───────────────┘
               │
               ▼
┌──────────────────────────────┐
│ PostgreSQL                   │
│ Database                     │
└──────────────────────────────┘

--- Low-level architecture

                 schema.prisma
                      │
                      │ Generate
                      ▼
             ┌──────────────────┐
             │  Prisma Client   │
             │ Auto-generated    │
             │ Type-safe API     │
             └────────┬─────────┘
                      │
                      ▼
             ┌──────────────────┐
             │ Prisma Driver    │   
             │ Adapter          │
             └────────┬─────────┘
                      │
                      ▼
             ┌──────────────────┐
             │ pg Driver        │
             │ Node.js PG       │
             │ PostgreSQL driver│
             └────────┬─────────┘
                      │
                      ▼
             ┌──────────────────┐
             │   PostgreSQL     │
             │    Database      │
             └──────────────────┘

Schema → Generate → Client → Adapter → Driver → Database

@prisma/adapter-pg - Connects Prisma Client to the PostgreSQL drive