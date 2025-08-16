# 🚀 NEU TreinaPad - Início Rápido

## ⚡ Deploy em 3 Minutos

### **Opção 1: Docker (Recomendado)**
```bash
# 1. Extrair e entrar na pasta
unzip neu-treinapad-deploy.zip
cd neu-treinapad-deploy

# 2. Subir aplicação
docker-compose up -d

# 3. Acessar
# http://localhost - Frontend
# http://localhost/api - API
```

### **Opção 2: Manual**
```bash
# Backend (Terminal 1)
cd football_manager_backend
pip install -r requirements.txt
python app_new.py

# Frontend (Terminal 2)
cd football_manager_frontend
npm install
npm run dev
```

---

## 🎯 URLs Importantes

- **App Principal:** http://localhost:5176
- **API Backend:** http://localhost:5001
- **Dashboard:** http://localhost:5001/api/observability/dashboard
- **Health Check:** http://localhost:5001/api/observability/health

---

## 📱 Como Usar

1. **Acesse** http://localhost:5176
2. **Login** automático (sem auth em dev)
3. **Navegue** pelos menus:
   - 📊 Dashboard - Visão geral
   - 👤 Jogadores - Gestão de atletas
   - 🏆 Times - Equipes
   - 🏃 Treinos - Sessões
   - 📈 Avaliações - Performance

---

## 🔧 Configurações Rápidas

### **Banco de Dados:**
- SQLite (desenvolvimento) ✅
- PostgreSQL (produção)

### **Portas:**
- Frontend: 5176
- Backend: 5001
- Nginx: 80 (Docker)

### **Dados de Teste:**
- 10 jogadores pré-cadastrados
- 5 posições diferentes
- Estatísticas funcionais

---

## 🆘 Problemas?

### **Porta ocupada:**
```bash
sudo lsof -ti:5001 | xargs -r sudo kill -9
sudo lsof -ti:5176 | xargs -r sudo kill -9
```

### **Dependências:**
```bash
# Backend
pip install flask flask-cors sqlalchemy pillow

# Frontend
npm install react react-dom vite
```

### **Cache:**
```bash
# Limpar cache frontend
rm -rf football_manager_frontend/node_modules/.vite
```

---

**Sistema funcionando? Explore todas as funcionalidades!** 🎉

