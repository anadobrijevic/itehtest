# 🎯 QUICK START GUIDE

> **ČITAJ PRVO OVO!**

## Tri opcije za pokretanje aplikacije:

### OPCIJA 1: Docker (PREPORUČENO - Najjednostavnije)

```bash
# Iz root foldera projekta
docker-compose up --build

# Čekaj dokle se sve ne pokrene...
# Frontend: http://localhost:3000
# Backend: http://localhost:5000/api
# Baza: postgres na 5432
```

✅ Sve se automatski konfigurira  
✅ Nema problema sa portovima lokalnom  
✅ Ekvivalentno production okruženju

---

### OPCIJA 2: Lokalno bez Dockera (Za razvoj)

**Terminal 1: Backend**
```bash
cd backend
npm install
npm run dev
```

**Terminal 2: Frontend (nova terminal instanca)**
```bash
cd frontend  
npm install
npm run dev
```

⚠️ **USLOVI:**
- PostgreSQL mora biti instaliran lokalno
- Kreiraj bazu: `createdb -U postgres chat_db`
- .env fajl mora biti konfigurisan

---

### OPCIJA 3: Docker samo za bazu + lokalni kod

```bash
# Samo PostgreSQL u Docker-u
docker run --name chat_db_local \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=chat_db \
  -p 5432:5432 \
  -d postgres:15-alpine

# Zatim kao OPCIJA 2 (Terminal 1 i 2)
```

---

## 🔧 ČESTA PITANJA

**P: Šta je to "M slovo" i narandžasta boja pored fajlova?**  
O: Git status - označava promenjene fajlove. Normalno je, ne smetaj se.

**P: Koja je razlika između `/app` i `/src/app` foldera?**  
O: Next.js 13+ preferira `src/app`. Stari `/app` folder se može obrisati.

**P: Backend ne vidi bazu?**  
O: PostgreSQL kontejner se pokreće kroz Docker Compose. Koristim `postgres` kao hostname (ime servisa).

**P: Port 3000 je već u upotrebi?**  
O: Promeni port: `docker-compose down` pa uredi `docker-compose.yml`

**P: Kako vidim šta se dešava u kontejneru?**  
O: `docker-compose logs -f backend` ili `docker-compose logs -f frontend`

---

## 📚 DETALJNI VODIČ

Detaljne instrukcije za sve scenarije: **[DOCKER_SETUP_SRB.md](./DOCKER_SETUP_SRB.md)**

---

## 🚀 TIP

**Za prvi put:** Koristi Docker (OPCIJA 1) - najjednostavnije i najjedvje deluje jer je sve izolovano.

Ukupno vreme do prvog pokretanja: **5-10 minuta**

---

Sada ide brže! 💪
