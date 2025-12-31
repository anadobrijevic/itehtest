# 📚 DETALJNI VODIČ ZA POKRETANJE APLIKACIJE SA DOCKEROM

## ✅ PREDUSLOVI

- **Docker** - [Preuzmi Docker Desktop](https://www.docker.com/products/docker-desktop)
- **Docker Compose** - dolazi sa Docker Desktop-om
- **Git** (opciono, ali preporučeno)

## 🐳 POKRETANJE SA DOCKEROM (PREPORUČENO)

### Korak 1: Provera da li Docker radi

```bash
docker --version
docker-compose --version
```

### Korak 2: Prebrisati starе kontejnere (ako postoje)

```bash
# Zaustaviti sve kontejnere
docker-compose down -v

# Obrisati sve Docker resurse (opciono)
docker system prune -a
```

### Korak 3: Pokrenuti aplikaciju sa Docker Compose

```bash
# Iz root direktorijuma projekta
docker-compose up --build
```

**Šta se dešava:**
- 📦 PostgreSQL baza se pokreće na port `5432`
- 🔧 Backend se builduje i pokreće na port `5000`
- 🎨 Frontend se builduje i pokreće na port `3000`
- 🔄 Database migracije se izvršavaju automatski

**Očekivani izlaz:**
```
postgres | LOG:  database system is ready to accept connections
backend | --- SERVER IS RUNNING ON PORT 5000 ---
frontend | ▲ Next.js 16.1.1 (Turbopack)
frontend | - Local:         http://localhost:3000
```

### Korak 4: Pristup aplikaciji

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000/api
- **Health Check**: http://localhost:5000/health

---

## 🚀 POKRETANJE BEZ DOCKERA (samo ako Docker ne radi)

### Korak 1: Instalacija dependencija

```bash
# Frontend
cd frontend
npm install

# Backend
cd ../backend
npm install
```

### Korak 2: Pokrenuti PostgreSQL lokalnu bazu

**Windows (ako ste instalirali PostgreSQL):**
```bash
# Pokreni PostgreSQL servis
pg_ctl -D "C:\Program Files\PostgreSQL\15\data" start

# Kreiraj bazu
createdb -U postgres chat_db
```

**ili koristi Docker samo za bazu:**
```bash
docker run --name postgres_local \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=chat_db \
  -p 5432:5432 \
  -d postgres:15-alpine
```

### Korak 3: Pokrenuti backend (u odvojenoj terminal instanci)

```bash
cd backend
npm run dev
```

**Očekivani izlaz:**
```
[nodemon] starting `ts-node src/server.ts`
--- SERVER IS RUNNING ON PORT 5000 ---
--- DATABASE CONNECTED SUCCESSFULLY ---
```

### Korak 4: Pokrenuti frontend (u trećoj terminal instanci)

```bash
cd frontend
npm run dev
```

**Očekivani izlaz:**
```
▲ Next.js 16.1.1 (Turbopack)
- Local:         http://localhost:3000
- Ready in 1246ms
```

---

## 🔧 ČESTI PROBLEMI I REŠENJA

### Problem 1: "Cannot connect to Docker daemon"
**Rešenje:** Pokreni Docker Desktop aplikaciju

### Problem 2: "Port 5000 is already in use"
**Rešenje:**
```bash
# Pronađi šta koristi port 5000
netstat -ano | findstr :5000

# Ubij proces (zameni PID)
taskkill /PID <PID> /F

# ili promeni port u docker-compose.yml
# ports:
#   - "5001:5000"
```

### Problem 3: "Database connection failed"
**Rešenje:**
```bash
# Proveri da li je postgres kontejner pokrenut
docker ps

# Pogledaj logove
docker logs chat_db

# Restartuaj docker
docker-compose restart postgres
```

### Problem 4: "Frontend ne učitava stranicu"
**Rešenje:**
- Očisti browser cache: `Ctrl+F5`
- Očisti Next.js cache: `rm -r frontend/.next`
- Restartuaj frontend: `npm run dev`

---

## 📋 KORISNE KOMANDE

### Docker komande

```bash
# Prikazi sve kontejnere
docker ps -a

# Pogledaj logove kontejnera
docker logs chat_backend
docker logs chat_frontend
docker logs chat_db

# Uđi u kontejner (interactive shell)
docker exec -it chat_backend sh
docker exec -it chat_db psql -U postgres -d chat_db

# Zaustavi kontejnere
docker-compose down

# Restartuaj aplikaciju
docker-compose restart

# Obriši sve (data se gubi!)
docker-compose down -v
```

### Database komande

```bash
# Uđi u PostgreSQL iz kontejnera
docker exec -it chat_db psql -U postgres -d chat_db

# Prikaži sve tabele
\dt

# Prikaži sve korisnike
SELECT * FROM users;

# Izlaz
\q
```

---

## 🛠️ RAZVOJ (Development mode)

### Za brže prototipiranje bez Docker-a:

**Terminal 1 - Backend:**
```bash
cd backend
npm run dev  # Hot reload sa nodemon
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev  # Hot reload sa Next.js
```

---

## 📦 BUILD ZA PRODUKCIJU

```bash
# Samo frontend
cd frontend
npm run build
npm start

# Samo backend
cd backend
npm run build
npm start

# Sa Dockerom (build image)
docker-compose build
docker-compose up  # bez --build
```

---

## ✨ STRUKTURA DIREKTORIJUMA

```
project-root/
├── docker-compose.yml          # Konfiguracija za sve servise
├── frontend/
│   ├── Dockerfile             # Build instrukcije za frontend
│   ├── src/
│   │   └── app/              # ✅ Koristimo ovaj app folder
│   ├── app/                   # ❌ Starog root app (može se obrisati)
│   ├── .env.local            # Env varijable za frontend
│   └── package.json
├── backend/
│   ├── Dockerfile            # Build instrukcije za backend
│   ├── src/
│   │   ├── server.ts
│   │   ├── config/
│   │   ├── controllers/
│   │   ├── entities/
│   │   ├── migrations/
│   │   └── routes/
│   ├── .env                 # Env varijable za backend
│   └── package.json
└── README.md
```

---

## 🎯 TIPIČNI WORKFLOW

1. **Prvi put:** `docker-compose up --build`
2. **Razvoj:** Kod se automatski reloaduje (hot reload)
3. **Premer:** Poseti http://localhost:3000
4. **Zaustavljanje:** `Ctrl+C` ili `docker-compose down`
5. **Nastavak:** `docker-compose up` (bez --build)

---

## 💡 TIPS

- Ako nešto ne radi, pogledaj logove: `docker-compose logs -f`
- Koristim Next.js turbopack za brže buildovanje
- Backend koristi ts-node za development (bez build-a)
- Database data persists u Docker volume `postgres_data`

---

**Za pitanja ili probleme, pogledaj logove i error poruke!** 🚀
