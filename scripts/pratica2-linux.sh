#!/bin/bash
# Script auxiliar para Prática 2 - Linux/macOS
# Infraestrutura de Sistemas Computacionais

echo "========================================="
echo "PRÁTICA 2: Gerenciamento de Armazenamento"
echo "========================================="
echo ""

# Detectar sistema operacional
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macOS"
else
    OS="Linux"
fi

echo "💻 Sistema detectado: $OS"
echo ""

echo "🔧 Executando comandos para análise de armazenamento..."
echo ""

echo "--- ITEM A: Espaço em Disco ---"
if [[ "$OS" == "macOS" ]]; then
    echo "Comando macOS: df -h"
    df -h
else
    echo "Comando Linux: df -h"
    df -h
fi
echo ""

echo "--- ITEM B: Lista de Dispositivos e Partições ---"
if [[ "$OS" == "macOS" ]]; then
    echo "Comando macOS: diskutil list"
    diskutil list
    echo ""
    echo "Informações detalhadas dos volumes:"
    diskutil info /
else
    echo "Comando Linux: lsblk"
    lsblk
    echo ""
    echo "Comando Linux: sudo fdisk -l"
    echo "Você pode ser solicitado a inserir sua senha..."
    sudo fdisk -l
fi
echo ""

echo "--- ITEM D: Informações de Memória ---"
if [[ "$OS" == "macOS" ]]; then
    echo "Comando macOS: Informações de memória"
    echo "Memória física total: $(($(sysctl -n hw.memsize) / 1024 / 1024 / 1024)) GB"
    echo "Informações de swap/paginação:"
    sysctl vm.swapusage
    echo ""
    echo "Status da memória virtual:"
    vm_stat
else
    echo "Comando Linux: free -h"
    free -h
    echo ""
    echo "Comando Linux: swapon --show"
    swapon --show
fi
echo ""

echo "✅ Comandos executados com sucesso!"
echo ""
echo "📝 Próximos passos:"
echo "1. Capture as telas dos comandos executados"
echo "2. Identifique uma partição não-primária (Item C)"
echo "3. Analise a conexão entre RAM e swap (Item E)"
echo "4. Avalie espaço para hibernação (Item F)"
echo ""

if [[ "$OS" == "macOS" ]]; then
    echo "💡 Dicas específicas para macOS:"
    echo "- Use Disk Utility para interface gráfica"
    echo "- Partições comuns: EFI, Recovery, Preboot"
    echo "- Arquivo de swap em: /private/var/vm/"
    echo "- Para mais detalhes: system_profiler SPStorageDataType"
else
    echo "💡 Dicas específicas para Linux:"
    echo "- Partições comuns: boot, swap, home"
    echo "- Arquivo de swap geralmente em /swapfile"
    echo "- Use 'lsblk -f' para ver sistemas de arquivos"
fi
echo ""
echo "📚 Conceitos importantes desta prática:"
echo "- Sistemas de arquivos e particionamento"
echo "- Hierarquia de memória"
echo "- Memória virtual e swap"
echo "- Gerenciamento de armazenamento"