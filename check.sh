#!/usr/bin/env bash
# 🚀 PRE-LAUNCH CHECKLIST

echo "═══════════════════════════════════════════════════════════════"
echo "  ✅ APLIKACIJA JE SPREMA ZA POKRETANJE"
echo "═══════════════════════════════════════════════════════════════"
echo ""

# Provera 1: Node.js
echo "📦 Proveravamo Node.js..."
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo "   ✅ Node.js je instaliran: $NODE_VERSION"
else
    echo "   ❌ Node.js NIJE instaliran! Preuzmi sa https://nodejs.org/"
    exit 1
fi

# Provera 2: npm
echo "📦 Proveravamo npm..."
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    echo "   ✅ npm je instaliran: $NPM_VERSION"
else
    echo "   ❌ npm NIJE instaliran!"
    exit 1
fi

# Provera 3: Docker
echo "🐳 Proveravamo Docker..."
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version)
    echo "   ✅ Docker je instaliran: $DOCKER_VERSION"
else
    echo "   ⚠️  Docker NIJE instaliran (opciono, ali preporučeno)"
    echo "      Preuzmi sa: https://www.docker.com/products/docker-desktop"
fi

# Provera 4: node_modules
echo "📁 Proveravamo node_modules..."
if [ -d "frontend/node_modules" ]; then
    echo "   ✅ Frontend node_modules postoji"
else
    echo "   ⚠️  Frontend node_modules nedostaje"
    echo "      Pokrenite: cd frontend && npm install"
fi

if [ -d "backend/node_modules" ]; then
    echo "   ✅ Backend node_modules postoji"
else
    echo "   ⚠️  Backend node_modules nedostaje"
    echo "      Pokrenite: cd backend && npm install"
fi

# Provera 5: Env fajlovi
echo "🔐 Proveravamo .env fajlove..."
if [ -f "backend/.env" ]; then
    echo "   ✅ backend/.env postoji"
else
    echo "   ⚠️  backend/.env nedostaje"
fi

if [ -f "frontend/.env.local" ]; then
    echo "   ✅ frontend/.env.local postoji"
else
    echo "   ⚠️  frontend/.env.local nedostaje"
fi

# Provera 6: Portovi
echo "🔌 Proveravamo portove..."
if ! lsof -Pi :3000 -sTCP:LISTEN -t >/dev/null ; then
    echo "   ✅ Port 3000 je dostupan"
else
    echo "   ❌ Port 3000 je zauzet! Uklonjite proces koji ga koristi."
fi

if ! lsof -Pi :5000 -sTCP:LISTEN -t >/dev/null ; then
    echo "   ✅ Port 5000 je dostupan"
else
    echo "   ❌ Port 5000 je zauzet! Uklonjite proces koji ga koristi."
fi

if ! lsof -Pi :5432 -sTCP:LISTEN -t >/dev/null ; then
    echo "   ✅ Port 5432 je dostupan (za bazu)"
else
    echo "   ⚠️  Port 5432 je zauzet (to je OK ako ste već pokrenuli bazu)"
fi

echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "  🎯 SLEDEĆI KORACI"
echo "═══════════════════════════════════════════════════════════════"
echo ""
echo "  OPCIJA 1 - Docker (PREPORUČENO):"
echo "    $ docker-compose up --build"
echo ""
echo "  OPCIJA 2 - Lokalno:"
echo "    Terminal 1: cd backend && npm run dev"
echo "    Terminal 2: cd frontend && npm run dev"
echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "  📍 PRISTUP APLIKACIJI"
echo "═══════════════════════════════════════════════════════════════"
echo ""
echo "  🎨 Frontend: http://localhost:3000"
echo "  🔧 Backend:  http://localhost:5000/api"
echo "  ❤️  Health:   http://localhost:5000/health"
echo ""
echo "═══════════════════════════════════════════════════════════════"
echo "  📚 DOKUMENTACIJA"
echo "═══════════════════════════════════════════════════════════════"
echo ""
echo "  1. Pročitaj: QUICK_START.md (3 min brzi start)"
echo "  2. Detalji:  DOCKER_SETUP_SRB.md (sve opcije)"
echo "  3. Arhitektura: ARCHITECTURE.md (kako je sagrađeno)"
echo ""
echo "═══════════════════════════════════════════════════════════════"
echo ""
