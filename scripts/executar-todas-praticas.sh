#!/bin/bash
# Script Master - Executa todas as práticas em sequência
# Infraestrutura de Sistemas Computacionais - Fase 1

clear
echo "========================================="
echo "🚀 PROJETO INFRAESTRUTURA - FASE 1"
echo "========================================="
echo ""

# Verificar sistema operacional
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="Linux"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macOS"
    echo "⚠️  ATENÇÃO: Você está no macOS!"
    echo "   Recomenda-se usar VM com Linux/Windows"
    echo "   Adaptações podem ser necessárias"
    echo ""
else
    OS="Windows"
fi

echo "💻 Sistema detectado: $OS"
echo ""

# Verificar preparação
echo "📋 CHECKLIST DE PREPARAÇÃO:"
echo "□ Navegador aberto com 3 abas:"
echo "  - Portal da PUCRS"
echo "  - Site de notícias"
echo "  - Vídeo no YouTube"
echo ""

read -p "✅ Preparação concluída? (s/N): " prep
if [[ $prep != "s" && $prep != "S" ]]; then
    echo "⚠️  Complete a preparação antes de continuar!"
    exit 1
fi

echo ""
echo "🔄 Iniciando execução das práticas..."
echo ""

# Criar diretório para logs
mkdir -p logs

# PRÁTICA 1
echo "========================================="
echo "📊 EXECUTANDO PRÁTICA 1"
echo "========================================="
if [ -f "scripts/pratica1-linux.sh" ]; then
    bash scripts/pratica1-linux.sh 2>&1 | tee logs/pratica1.log
else
    echo "❌ Script da Prática 1 não encontrado!"
fi

read -p "📸 Capturas da Prática 1 concluídas? (s/N): " cap1
echo ""

# PRÁTICA 2
echo "========================================="
echo "💾 EXECUTANDO PRÁTICA 2"
echo "========================================="
if [ -f "scripts/pratica2-linux.sh" ]; then
    bash scripts/pratica2-linux.sh 2>&1 | tee logs/pratica2.log
else
    echo "❌ Script da Prática 2 não encontrado!"
fi

read -p "📸 Capturas da Prática 2 concluídas? (s/N): " cap2
echo ""

# PRÁTICA 3
echo "========================================="
echo "⚙️  EXECUTANDO PRÁTICA 3"
echo "========================================="
if [ -f "scripts/pratica3-linux.sh" ]; then
    bash scripts/pratica3-linux.sh 2>&1 | tee logs/pratica3.log
else
    echo "❌ Script da Prática 3 não encontrado!"
fi

read -p "📸 Capturas da Prática 3 concluídas? (s/N): " cap3
echo ""

# PRÁTICA 4
echo "========================================="
echo "📈 EXECUTANDO PRÁTICA 4"
echo "========================================="
if [ -f "scripts/pratica4-linux.sh" ]; then
    bash scripts/pratica4-linux.sh 2>&1 | tee logs/pratica4.log
else
    echo "❌ Script da Prática 4 não encontrado!"
fi

read -p "📸 Capturas da Prática 4 concluídas? (s/N): " cap4
echo ""

# Resumo final
echo "========================================="
echo "📋 RESUMO DA EXECUÇÃO"
echo "========================================="
echo "Prática 1 - Análise do Sistema: $cap1"
echo "Prática 2 - Armazenamento: $cap2"
echo "Prática 3 - Processos: $cap3"
echo "Prática 4 - Monitoramento: $cap4"
echo ""

# Verificar se todas foram concluídas
if [[ $cap1 == "s" && $cap2 == "s" && $cap3 == "s" && $cap4 == "s" ]]; then
    echo "✅ TODAS AS PRÁTICAS CONCLUÍDAS!"
    echo ""
    echo "📝 Próximos passos:"
    echo "1. Organize as capturas nas pastas correspondentes"
    echo "2. Edite as imagens com setas e círculos"
    echo "3. Preencha o template de relatório em docs/template-relatorio.md"
    echo "4. Complete sua análise conectando com teoria"
    echo ""
    echo "📊 Estrutura esperada das capturas:"
    echo "capturas/"
    echo "├── pratica-1/"
    echo "│   ├── item-a.png"
    echo "│   └── ..."
    echo "├── pratica-2/"
    echo "├── pratica-3/"
    echo "└── pratica-4/"
    echo ""
else
    echo "⚠️  Algumas práticas precisam ser revisadas"
    echo "   Verifique os logs em: logs/"
fi

echo ""
echo "🎓 Boa sorte com seu relatório!"
echo "📚 Consulte docs/referencias.md para conceitos teóricos"