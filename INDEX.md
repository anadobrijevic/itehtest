# 📑 INDEKS DOKUMENTACIJE

## 🎯 GDE POČETI?

### Za svaki slučaj:

#### 1️⃣ **Prvo pročitaj** (2 minuta)
- **[SUMMARY.md](./SUMMARY.md)** - Šta je urađeno, šta je rešeno, šta je potrebno

#### 2️⃣ **Brzi start** (3 minuta)
- **[QUICK_START.md](./QUICK_START.md)** - Tri opcije za pokretanje aplikacije

#### 3️⃣ **Detaljni vodič** (20 minuta)
- **[DOCKER_SETUP_SRB.md](./DOCKER_SETUP_SRB.md)** - Sve opcije, problemi i rešenja

#### 4️⃣ **Kako je sagrađeno** (15 minuta)
- **[ARCHITECTURE.md](./ARCHITECTURE.md)** - Vizuelni dijagrami, tehnologije, baza podataka

---

## 📋 PREGLED FAJLOVA

| Fajl | Veličina | Cilj | Čitati? |
|------|---------|------|---------|
| SUMMARY.md | 1 KB | Sažetak svega | ✅ PRVO |
| QUICK_START.md | 2 KB | Brzi pokretanje | ✅ DRUGO |
| DOCKER_SETUP_SRB.md | 12 KB | Detaljni Docker vodič | ✅ TREĆE |
| ARCHITECTURE.md | 15 KB | Kako je sagrađeno | Opciono |
| SOLUTIONS.md | 3 KB | Rešenja problema | ✅ Ako nešto ne radi |
| check.sh | 2 KB | Pre-launch checklist | Opciono |

---

## 🚀 BRZI START (5 MINUTA)

```bash
# Korak 1: Prebrisaj stare kontejnere
docker-compose down -v

# Korak 2: Pokreni sve
docker-compose up --build

# Korak 3: Čekaj finalni log
# --- SERVER IS RUNNING ON PORT 5000 ---

# Korak 4: Otidi do aplikacije
# http://localhost:3000
```

---

## 🔧 PROBLEMI I REŠENJA

| Problem | Fajl | Linija |
|---------|------|--------|
| "Port je zauzet" | DOCKER_SETUP_SRB.md | Problem 2 |
| "Cannot connect to Docker" | DOCKER_SETUP_SRB.md | Problem 1 |
| "Database connection failed" | DOCKER_SETUP_SRB.md | Problem 3 |
| "Frontend se ne učitava" | DOCKER_SETUP_SRB.md | Problem 4 |
| "M slovo i narandžasta boja" | SOLUTIONS.md | Problem #1 |
| "Import greške" | SOLUTIONS.md | Problem #2 |

---

## ✅ ŠTA JE REŠENO

### 🎨 Frontend
- ✅ Import greške (`react/next/navigation`, `react-hot-toast`)
- ✅ Pokrenut na portu 3000
- ✅ Bez grešaka u src/app
- ✅ Konfiguriran Next.js 16.1.1

### 🔧 Backend
- ✅ Popravljen package.json format
- ✅ Pokrenut na portu 5000
- ✅ Sve dependencije instalirane
- ✅ Server spreman čekati na bazu

### 📦 Docker
- ✅ docker-compose.yml konfigurisan
- ✅ PostgreSQL 15 u kontejneru
- ✅ Sve tri aplikacije u Dockeru
- ✅ Automatske migracije baze

### 📚 Dokumentacija
- ✅ 5 MD fajlova za sve opcije
- ✅ Vizuelni diagrami
- ✅ Česti problemi + rešenja
- ✅ Brzi start i detaljni vodiči

---

## 📊 TEHNOLOGIJE

```
Frontend:  Next.js 16.1.1, React 19, TypeScript, Tailwind CSS
Backend:   Express.js 5.2, TypeScript, TypeORM, Socket.IO
Database:  PostgreSQL 15 (Alpine)
DevOps:    Docker, Docker Compose
Auth:      JWT + bcryptjs
```

---

## 🎯 PREGLED DIREKTORIJUMA

```
.
├── SUMMARY.md                    ← ČITAJ PRVO
├── QUICK_START.md               ← BRZI START
├── DOCKER_SETUP_SRB.md           ← DETALJNI VODIČ
├── ARCHITECTURE.md              ← ARHITEKTURA
├── SOLUTIONS.md                 ← REŠENJA PROBLEMA
│
├── docker-compose.yml           ← Docker konfiguracija
├── check.sh                      ← Pre-launch checklist
│
├── frontend/
│   ├── src/app/                 ← ✅ Koristi se ovaj app!
│   ├── app/                     ← ❌ Stari app (može se obrisati)
│   ├── Dockerfile
│   ├── .env.local
│   ├── next.config.ts
│   └── package.json
│
└── backend/
    ├── src/
    │   ├── server.ts
    │   ├── config/
    │   ├── controllers/
    │   ├── entities/
    │   ├── routes/
    │   ├── socket/
    │   └── migrations/
    ├── Dockerfile
    ├── .env
    └── package.json
```

---

## 💡 KORISNI COMANDИ

### Docker
```bash
docker-compose up --build        # Pokreni sve
docker-compose down -v           # Zaustavi + obriši data
docker ps -a                     # Prikaži sve kontejnere
docker logs chat_backend         # Vidi logove
docker exec -it chat_backend sh  # Uđi u kontejner
```

### Git
```bash
git status -s                    # Vidi promenjene fajlove
git add .                        # Dodaj sve
git commit -m "message"          # Commit sa porukom
git push                         # Pošalji na remote
```

### npm (Frontend/Backend)
```bash
npm install                      # Instaliraj dependencije
npm run dev                      # Pokreni u dev modu
npm run build                    # Build za produkciju
npm start                        # Pokreni build verziju
```

---

## 🌐 PRISTUP APLIKACIJI

Čim je sve pokrenut:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000/api
- **Health Check**: http://localhost:5000/health
- **Database**: postgres://postgres:postgres@localhost:5432/chat_db

---

## 📞 ČESTA PITANJA

**P: Gde je aplikacija?**
A: Frontend na 3000, Backend na 5000, Baza na 5432

**P: Šta je Docker?**
A: Čitaj DOCKER_SETUP_SRB.md stranica 1

**P: Šta su te M i narandžasta boja?**
A: Git status, čitaj SOLUTIONS.md

**P: Kako pristupam bazi?**
A: `docker exec -it chat_db psql -U postgres -d chat_db`

**P: Šta ako nešto ne radi?**
A: Pogledaj logove: `docker-compose logs -f`

---

## 🎊 ZAKLJUČAK

Sve je uređeno, dokumentovano i sprema za:

✅ Lokalnu razvojnu sredinu  
✅ Testiranje sa Dockerom  
✅ Deployovanje u produkciju  
✅ Dalje održavanje i razvoj  

**Početna komanda:**
```bash
docker-compose up --build
```

**Malo čekanja...**

**Rezultat:**
```
✅ Frontend: http://localhost:3000
✅ Backend: http://localhost:5000
✅ Database: PostgreSQL je spreman
✅ Real-time: Socket.IO je aktivan
```

**Uživaj! 🎉**

---

**Sve je dokumentovano u 5 md fajlova!**
