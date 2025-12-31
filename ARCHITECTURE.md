# 🏗️ ARHITEKTURA APLIKACIJE

```
┌─────────────────────────────────────────────────────────────────┐
│                        KORISNIK KOMPJUTER                         │
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │                  WEB BROWSER (CHROME)                     │   │
│  │                  http://localhost:3000                   │   │
│  │                                                           │   │
│  │  ┌────────────────────────────────────────────────────┐  │   │
│  │  │         NEXT.JS FRONTEND (React)                   │  │   │
│  │  │                                                     │  │   │
│  │  │  • Login & Register                                │  │   │
│  │  │  • Chat messages                                   │  │   │
│  │  │  • User list                                       │  │   │
│  │  │  • Admin reports                                   │  │   │
│  │  │  • Responsive UI (CSS Grid)                        │  │   │
│  │  │                                                     │  │   │
│  │  │  Framework: Next.js 16.1.1 + Turbopack           │  │   │
│  │  │  Port: 3000                                        │  │   │
│  │  └────────────────────────────────────────────────────┘  │   │
│  │                          ↕                                │   │
│  │              HTTP & WebSocket (Socket.IO)                │   │
│  │                                                           │   │
│  │  ┌────────────────────────────────────────────────────┐  │   │
│  │  │         EXPRESS.JS BACKEND (Node.js)                │  │   │
│  │  │                                                     │  │   │
│  │  │  Routes:                                            │  │   │
│  │  │    • /api/auth (Register, Login)                   │  │   │
│  │  │    • /api/users (Get all users)                    │  │   │
│  │  │    • /api/chats (Manage chats)                     │  │   │
│  │  │    • /api/messages (Send, edit, delete)           │  │   │
│  │  │    • /api/reports (Report messages)                │  │   │
│  │  │                                                     │  │   │
│  │  │  Middleware:                                        │  │   │
│  │  │    • JWT Authentication                            │  │   │
│  │  │    • CORS (Cross-Origin)                           │  │   │
│  │  │    • Input validation                              │  │   │
│  │  │                                                     │  │   │
│  │  │  Port: 5000                                        │  │   │
│  │  │  Database: PostgreSQL (TypeORM)                   │  │   │
│  │  │  WebSocket: Socket.IO                              │  │   │
│  │  └────────────────────────────────────────────────────┘  │   │
│  │                          ↕                                │   │
│  │                  TCP 5432 (PostgreSQL)                     │   │
│  │                                                           │   │
│  │  ┌────────────────────────────────────────────────────┐  │   │
│  │  │         POSTGRESQL BAZA PODATAKA                     │  │   │
│  │  │                                                     │  │   │
│  │  │  Tables:                                            │  │   │
│  │  │    • users (Korisnici)                             │  │   │
│  │  │    • chats (Privatni/grupni četovi)               │  │   │
│  │  │    • chat_memberships (Članovi četova)            │  │   │
│  │  │    • messages (Poruke)                             │  │   │
│  │  │    • message_reports (Prijave poruka)             │  │   │
│  │  │                                                     │  │   │
│  │  │  Port: 5432                                        │  │   │
│  │  │  Version: PostgreSQL 15 Alpine                     │  │   │
│  │  └────────────────────────────────────────────────────┘  │   │
│  │                                                           │   │
│  └──────────────────────────────────────────────────────────┘   │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘


╔══════════════════════════════════════════════════════════════════╗
║           POKRETANJE SA DOCKER-OM (docker-compose)                ║
╚══════════════════════════════════════════════════════════════════╝

┌─────────────────────────────────────────────────────────────────┐
│  DOCKER KONTEJNERI (Izolovani procesi)                          │
│                                                                  │
│  Container 1: chat_frontend                                     │
│  ├─ Image: node:20-alpine                                      │
│  ├─ Port: 3000:3000 (Next.js)                                  │
│  └─ Command: npm run dev                                       │
│                                                                  │
│  Container 2: chat_backend                                      │
│  ├─ Image: node:20-alpine                                      │
│  ├─ Port: 5000:5000 (Express)                                  │
│  ├─ Env: DB_HOST=postgres (koristi ime servisa!)               │
│  └─ Command: npm run dev (ts-node)                             │
│                                                                  │
│  Container 3: chat_db (PostgreSQL)                             │
│  ├─ Image: postgres:15-alpine                                  │
│  ├─ Port: 5432:5432                                            │
│  ├─ Env: POSTGRES_PASSWORD=postgres                            │
│  ├─ Env: POSTGRES_DB=chat_db                                   │
│  └─ Volume: postgres_data (persistent storage)                 │
│                                                                  │
│  Network: chat_network (povezuje sve kontejnere)               │
└─────────────────────────────────────────────────────────────────┘


╔══════════════════════════════════════════════════════════════════╗
║           AUTENTIFIKACIJA & BEZBEDNOST                            ║
╚══════════════════════════════════════════════════════════════════╝

Login/Register Flow:
1. Korisnik unese email & lozinka
2. Backend hash-a lozinku sa bcryptjs (10 rounds)
3. Backend pravi JWT token (7 dana validnosti)
4. Frontend čuva token u localStorage
5. Frontend šalje token u svakom API zahtevom (Authorization header)
6. Backend verifikuje token middleware-om

Zaštite:
✓ Password hashing (bcryptjs)
✓ JWT token authentication
✓ CORS (samo http://localhost:3000)
✓ Input validation (express-validator)
✓ User suspension/ban system
✓ Message reporting system


╔══════════════════════════════════════════════════════════════════╗
║           REALTIME KOMUNIKACIJA (WebSocket)                       ║
╚══════════════════════════════════════════════════════════════════╝

Socket.IO Events:
┌─────────────────────┬──────────────────────────────────────┐
│ Event               │ Šta se dešava                        │
├─────────────────────┼──────────────────────────────────────┤
│ join_chat           │ Korisnik ulazi u čet                 │
│ leave_chat          │ Korisnik izlazi iz četa              │
│ send_message        │ Nova poruka je poslata               │
│ new_message         │ Svi u četu vide novu poruku          │
│ edit_message        │ Poruka se menja                      │
│ message_edited      │ Svi vide izmenjenu poruku            │
│ delete_message      │ Poruka se briše                      │
│ message_deleted     │ Svi vide obrisanu poruku             │
│ typing_start        │ Korisnik počinje pisati              │
│ user_typing         │ Svi vide "X je pisanje..."           │
│ typing_stop         │ Korisnik prestaje pisati             │
│ user_stopped_typing │ Svi vide da je prestao pisati        │
└─────────────────────┴──────────────────────────────────────┘


╔══════════════════════════════════════════════════════════════════╗
║           DATABAZA ŠEMA (ER Diagram)                              ║
╚══════════════════════════════════════════════════════════════════╝

USERS
├─ id (UUID, Primary Key)
├─ email (String, Unique)
├─ password (String, hashed)
├─ firstName (String)
├─ lastName (String)
├─ role (Enum: user, moderator, admin)
├─ status (Enum: active, suspended, banned)
├─ isOnline (Boolean)
├─ lastSeen (Timestamp)
├─ profilePicture (String)
└─ suspendedUntil (Timestamp, nullable)

CHATS
├─ id (UUID, Primary Key)
├─ type (Enum: private, group)
├─ name (String, nullable - za grupu)
├─ description (String, nullable)
├─ groupImage (String, nullable)
├─ createdAt (Timestamp)
└─ updatedAt (Timestamp)

CHAT_MEMBERSHIPS (veza Many-to-Many)
├─ id (UUID, Primary Key)
├─ userId (Foreign Key -> Users.id)
├─ chatId (Foreign Key -> Chats.id)
├─ role (Enum: member, moderator, admin)
├─ isMuted (Boolean)
└─ joinedAt (Timestamp)

MESSAGES
├─ id (UUID, Primary Key)
├─ chatId (Foreign Key -> Chats.id)
├─ senderId (Foreign Key -> Users.id)
├─ type (Enum: text, file, gif)
├─ content (Text)
├─ fileUrl (String, nullable)
├─ fileName (String, nullable)
├─ isEdited (Boolean)
├─ isDeleted (Boolean)
├─ createdAt (Timestamp)
└─ updatedAt (Timestamp)

MESSAGE_REPORTS
├─ id (UUID, Primary Key)
├─ messageId (Foreign Key -> Messages.id)
├─ reporterId (Foreign Key -> Users.id)
├─ reason (Enum: spam, harassment, hate_speech, inappropriate, other)
├─ additionalComment (Text, nullable)
├─ status (Enum: pending, reviewed, resolved, dismissed)
├─ reviewedById (Foreign Key -> Users.id, nullable)
├─ reviewNotes (Text, nullable)
├─ createdAt (Timestamp)
└─ updatedAt (Timestamp)


╔══════════════════════════════════════════════════════════════════╗
║           TEHNOLOGIJE KOJA SE KORISTI                             ║
╚══════════════════════════════════════════════════════════════════╝

FRONTEND:
┌────────────────────────────────────────┐
│ Framework: Next.js 16.1.1              │
│ Language: TypeScript                   │
│ UI Components:                         │
│  • React 19.2.3                        │
│  • Tailwind CSS 4                      │
│  • Headless UI                         │
│  • Heroicons                           │
│ Libraries:                             │
│  • socket.io-client (Real-time)        │
│  • react-hot-toast (Notifications)     │
│  • axios (HTTP client)                 │
│  • date-fns (Date formatting)          │
│ Build: Turbopack (brž od Webpack)      │
└────────────────────────────────────────┘

BACKEND:
┌────────────────────────────────────────┐
│ Framework: Express.js 5.2.1            │
│ Language: TypeScript                   │
│ Database ORM: TypeORM 0.3.28           │
│ Authentication:                        │
│  • jsonwebtoken (JWT)                  │
│  • bcryptjs (Password hashing)         │
│ Real-time: Socket.IO 4.8.1             │
│ Utilities:                             │
│  • cors (Cross-origin)                 │
│  • express-validator (Input validation)│
│  • multer (File uploads)               │
│  • dotenv (Environment variables)      │
│ Dev Tools:                             │
│  • ts-node (Run TypeScript directly)   │
│  • nodemon (Auto-restart on changes)   │
│  • typescript 5.9.3                    │
└────────────────────────────────────────┘

DATABASE:
┌────────────────────────────────────────┐
│ System: PostgreSQL 15 (Alpine)         │
│ Persistence: Docker Volume             │
│ Migrations: TypeORM                    │
│ Driver: pg (node-postgres)             │
└────────────────────────────────────────┘


╔══════════════════════════════════════════════════════════════════╗
║           RAZVOJ & DEPLOYMENT                                     ║
╚══════════════════════════════════════════════════════════════════╝

Development (lokalno):
$ npm run dev          # Frontend - Hot reload sa Turbopack
$ npm run dev          # Backend - Hot reload sa nodemon

Production (Build):
$ npm run build        # Build optimizovan za produkciju
$ npm start            # Pokreni Build verziju

Docker:
$ docker-compose up --build    # Build i pokreni sve
$ docker-compose down -v       # Zaustavi i obriši podatke
$ docker logs <container>      # Pogledaj logove
```

---

## 📊 VELIČINA KOMPONENTI

```
Frontend:
├─ src/app/         (Main pages)          ~50 KB
├─ src/components/  (React components)    ~80 KB
├─ src/lib/         (Utilities)           ~20 KB
├─ src/context/     (Context API)        ~15 KB
└─ src/types/       (TypeScript types)    ~10 KB
Total: ~175 KB

Backend:
├─ src/controllers/ (Business logic)      ~60 KB
├─ src/entities/    (Database schemas)    ~30 KB
├─ src/routes/      (API endpoints)       ~20 KB
├─ src/middleware/  (Auth, validation)    ~15 KB
├─ src/socket/      (WebSocket)          ~25 KB
└─ src/migrations/  (Database versions)   ~35 KB
Total: ~185 KB

Database:
└─ 5 tables (~10-20 MB u produkciji)
```

---

**Sva dokumentacija je dostupna u readme fajlovima!** 📚
