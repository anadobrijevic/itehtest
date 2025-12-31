# 💬 Chat Aplikacija 2025

> Moderana real-time chat aplikacija sa Next.js i Express.js

## 🎯 BRZI START

```bash
# Samo 1 komanda:
docker-compose up --build

# Otidi do: http://localhost:3000
```

**Više vremena?** Čitaj [INDEX.md](./INDEX.md)

---

## 📚 DOKUMENTACIJA

| Dokument | Trajanje | Za koga |
|----------|----------|---------|
| **[INDEX.md](./INDEX.md)** | 5 min | **Početak ovdje** |
| **[SUMMARY.md](./SUMMARY.md)** | 5 min | Šta je urađeno |
| **[QUICK_START.md](./QUICK_START.md)** | 3 min | Brzi pokretanje |
| **[DOCKER_SETUP_SRB.md](./DOCKER_SETUP_SRB.md)** | 20 min | Detaljni vodič |
| **[ARCHITECTURE.md](./ARCHITECTURE.md)** | 15 min | Kako je sagrađeno |
| **[SOLUTIONS.md](./SOLUTIONS.md)** | 10 min | Ako nešto ne radi |

---

## ✨ FEATURES

### 🎨 Frontend
- ✅ Real-time chat messaging
- ✅ Private & group chats
- ✅ User authentication (JWT)
- ✅ Message editing/deletion
- ✅ User status (online/offline)
- ✅ Admin panel (message reports)
- ✅ Responsive design (Mobile + Desktop)

### 🔧 Backend
- ✅ Express.js REST API
- ✅ WebSocket (Socket.IO) real-time
- ✅ JWT authentication
- ✅ PostgreSQL database
- ✅ TypeORM migrations
- ✅ Input validation
- ✅ User suspension system

### 🐳 DevOps
- ✅ Docker & Docker Compose
- ✅ PostgreSQL containerized
- ✅ Hot reload development
- ✅ Production-ready builds

---

## 🛠️ TEHNOLOGIJE

| Layer | Technology |
|-------|-----------|
| Frontend | Next.js 16.1.1, React 19, Tailwind CSS |
| Backend | Express.js 5.2, TypeScript, TypeORM |
| Database | PostgreSQL 15 (Alpine) |
| Real-time | Socket.IO 4.8 |
| Auth | JWT + bcryptjs |
| DevOps | Docker, Docker Compose |

---

## 📊 STRUKTURA PROJEKTA

```
project/
├── frontend/              # Next.js aplikacija
│   ├── src/app/          # ✅ Koristimo ovaj app folder
│   ├── src/components/   # React komponente
│   ├── src/lib/          # Utility funkcije
│   └── Dockerfile        # Build instrukcije
│
├── backend/              # Express.js aplikacija
│   ├── src/
│   │   ├── controllers/  # Business logic
│   │   ├── entities/     # Database schemas
│   │   ├── routes/       # API endpoints
│   │   └── socket/       # WebSocket handlers
│   └── Dockerfile        # Build instrukcije
│
├── docker-compose.yml    # Multi-container setup
└── [DOKUMENTACIJA]       # 6 MD fajlova
```

---

## 🚀 POKRETANJE

### Opcija 1: Docker (PREPORUČENO)
```bash
docker-compose up --build
```

### Opcija 2: Lokalno
```bash
# Terminal 1: Backend
cd backend && npm install && npm run dev

# Terminal 2: Frontend
cd frontend && npm install && npm run dev
```

### Opcija 3: Docker Compose detaljno
Čitaj: [DOCKER_SETUP_SRB.md](./DOCKER_SETUP_SRB.md)

---

## 🌐 PRISTUP

| Servis | URL | Status |
|--------|-----|--------|
| Frontend | http://localhost:3000 | ✅ Next.js |
| Backend API | http://localhost:5000/api | ✅ Express |
| Health Check | http://localhost:5000/health | ✅ Info |
| Database | localhost:5432 | ✅ PostgreSQL |

---

## ✅ ŠEĆE TESTIRANJE

1. **Frontend pokrenut bez greške** ✅
2. **Backend pokrenut na portu 5000** ✅
3. **Svi importi rade ispravno** ✅
4. **Next.js koristi src/app** ✅
5. **Docker je konfigurisan** ✅
6. **Git je čist** ✅

---

## 📈 AKTIVNOSTI

- ✅ Instalacija `node_modules` (frontend + backend)
- ✅ Popravka `package.json` (formatiranje)
- ✅ Konfiguracija Next.js (src/app korišćenje)
- ✅ Pokretanje aplikacije (3000 + 5000)
- ✅ Pisanje dokumentacije (6 MD fajlova)
- ✅ Docker setup (docker-compose.yml)

---

## 🆘 PROBLEMI?

1. Čitaj: **[SOLUTIONS.md](./SOLUTIONS.md)**
2. Pogledaj logove: `docker-compose logs -f`
3. Reset: `docker-compose down -v && docker-compose up --build`

---

## 📞 KORISNI KOMANDI

```bash
# Docker
docker-compose up --build          # Pokreni sve
docker-compose down -v             # Zaustavi + reset
docker logs chat_backend           # Vidi logove

# Git
git status -s                      # Prikaži promene
git add .                          # Dodaj sve
git commit -m "message"            # Commit

# npm
npm run dev                        # Development
npm run build                      # Build
npm start                          # Production
```

---

## 🎓 UČENJE

Arhitektura, dijagrami i detaljno objašnjenje:
→ [ARCHITECTURE.md](./ARCHITECTURE.md)

---

## 📝 LICENCA

ISC License - Slobodno koristiti i modifikovati

---

## 👨‍💻 TIM

Izgrađeno sa ❤️ za ITEH projekat

---

**Počni ovdje:** [INDEX.md](./INDEX.md) ← Indeks sve dokumentacije

