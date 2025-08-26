#!/bin/bash
# Script auxiliar para Prática 1 - Linux/macOS
# Infraestrutura de Sistemas Computacionais

echo "========================================="
echo "PRÁTICA 1: Análise Geral do Sistema"
echo "========================================="
echo ""

echo "📋 Preparação:"
echo "- Certifique-se de ter o navegador aberto com 3 abas"
echo "- Portal da PUCRS, site de notícias e vídeo no YouTube"
echo ""

# Detectar sistema operacional
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macOS"
else
    OS="Linux"
fi

echo "💻 Sistema detectado: $OS"
echo ""

echo "🔧 Executando comandos para análise do sistema..."
echo ""

echo "--- ITEM A: Informações da CPU ---"
if [[ "$OS" == "macOS" ]]; then
    echo "Comando macOS: sysctl (informações do processador)"
    echo "Informações básicas da CPU:"
    sysctl -n machdep.cpu.brand_string
    echo "Núcleos físicos: $(sysctl -n hw.physicalcpu)"
    echo "Núcleos lógicos: $(sysctl -n hw.logicalcpu)"
    echo "Cache L1 Instruction: $(sysctl -n hw.l1icachesize) bytes"
    echo "Cache L1 Data: $(sysctl -n hw.l1dcachesize) bytes"
    echo "Cache L2: $(sysctl -n hw.l2cachesize) bytes"
    echo "Cache L3: $(sysctl -n hw.l3cachesize) bytes"
else
    echo "Comando Linux: lscpu"
    lscpu
fi
echo ""

echo "--- ITEM A: Monitoramento de Processos ---"
if [[ "$OS" == "macOS" ]]; then
    echo "Comando macOS: top (pressione 'q' para sair)"
    echo "💡 Use Activity Monitor para interface gráfica"
    echo "Aguarde 3 segundos antes de abrir o top..."
    sleep 3
    top
else
    echo "Comando Linux: htop (pressione 'q' para sair)"
    echo "Aguarde 3 segundos antes de abrir o htop..."
    sleep 3
    htop
fi

echo ""
echo "✅ Comandos executados com sucesso!"
echo ""
echo "📝 Próximos passos:"
echo "1. Capture as telas dos comandos executados"
echo "2. Edite as imagens com setas e círculos"
echo "3. Responda aos itens B, C, D e E conforme o template"
echo "4. Conecte suas respostas com os conceitos teóricos"
echo ""
echo "💡 Dicas específicas para macOS:"
echo "- Use Activity Monitor (Applications/Utilities) para interface gráfica"
echo "- Para mais detalhes: system_profiler SPHardwareDataType"
echo "- Monitore processos: ps aux | grep [navegador]"
echo ""
echo "📚 Conceitos importantes desta prática:"
echo "- Arquitetura de processadores"
echo "- Hierarquia de cache"
echo "- Diferença entre processo e thread"
echo "- Multitasking e gerenciamento de recursos"