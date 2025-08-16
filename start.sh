#!/bin/bash

echo "🚀 NEU TreinaPad - Inicialização Automática"
echo "=========================================="

# Verificar se Docker está instalado
if ! command -v docker &> /dev/null; then
    echo "❌ Docker não encontrado. Instalando..."
    curl -fsSL https://get.docker.com -o get-docker.sh
    sudo sh get-docker.sh
    sudo usermod -aG docker $USER
    echo "✅ Docker instalado. Reinicie o terminal e execute novamente."
    exit 1
fi

# Verificar se Docker Compose está disponível
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose não encontrado"
    exit 1
fi

echo "🔍 Verificando sistema..."

# Parar processos nas portas se existirem
echo "🧹 Limpando portas..."
sudo lsof -ti:5001 | xargs -r sudo kill -9 2>/dev/null || true
sudo lsof -ti:5176 | xargs -r sudo kill -9 2>/dev/null || true
sudo lsof -ti:80 | xargs -r sudo kill -9 2>/dev/null || true

# Criar .env se não existir
if [ ! -f .env ]; then
    echo "📝 Criando arquivo .env..."
    cp .env.example .env
fi

# Escolher método de deploy
echo ""
echo "🎯 Escolha o método de deploy:"
echo "1) Docker Compose (Recomendado)"
echo "2) Manual (Desenvolvimento)"
echo ""
read -p "Digite sua escolha (1 ou 2): " choice

case $choice in
    1)
        echo "🐳 Iniciando com Docker Compose..."
        
        # Verificar se docker-compose.yml existe
        if [ ! -f docker-compose.yml ]; then
            echo "❌ docker-compose.yml não encontrado"
            exit 1
        fi
        
        # Subir aplicação
        echo "🚀 Subindo aplicação..."
        docker-compose up -d
        
        echo ""
        echo "✅ Aplicação iniciada com sucesso!"
        echo ""
        echo "🌐 URLs disponíveis:"
        echo "   Frontend: http://localhost"
        echo "   API: http://localhost/api"
        echo "   Dashboard: http://localhost/api/observability/dashboard"
        echo ""
        echo "📊 Para ver logs:"
        echo "   docker-compose logs -f"
        echo ""
        echo "🛑 Para parar:"
        echo "   docker-compose down"
        ;;
        
    2)
        echo "🔧 Iniciando manualmente..."
        
        # Verificar Node.js
        if ! command -v node &> /dev/null; then
            echo "❌ Node.js não encontrado. Instale Node.js 18+ primeiro."
            exit 1
        fi
        
        # Verificar Python
        if ! command -v python3 &> /dev/null; then
            echo "❌ Python3 não encontrado. Instale Python 3.8+ primeiro."
            exit 1
        fi
        
        echo "📦 Instalando dependências do backend..."
        cd football_manager_backend
        pip3 install -r requirements.txt
        
        echo "🚀 Iniciando backend..."
        python3 app_new.py &
        BACKEND_PID=$!
        cd ..
        
        echo "📦 Instalando dependências do frontend..."
        cd football_manager_frontend
        npm install
        
        echo "🚀 Iniciando frontend..."
        npm run dev &
        FRONTEND_PID=$!
        cd ..
        
        echo ""
        echo "✅ Aplicação iniciada com sucesso!"
        echo ""
        echo "🌐 URLs disponíveis:"
        echo "   Frontend: http://localhost:5176"
        echo "   Backend: http://localhost:5001"
        echo "   Dashboard: http://localhost:5001/api/observability/dashboard"
        echo ""
        echo "🛑 Para parar, pressione Ctrl+C"
        echo ""
        
        # Aguardar Ctrl+C
        trap "echo '🛑 Parando aplicação...'; kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit" INT
        wait
        ;;
        
    *)
        echo "❌ Opção inválida"
        exit 1
        ;;
esac

