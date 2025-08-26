#!/bin/bash
# Script auxiliar para Prática 4 - Linux/macOS
# Infraestrutura de Sistemas Computacionais

echo "========================================="
echo "PRÁTICA 4: Monitoramento de Recursos"
echo "========================================="
echo ""

echo "📋 Preparação:"
echo "- Mantenha o navegador aberto com 3 abas"
echo "- Prepare um vídeo longo em resolução 1080p"
echo ""

# Detectar sistema operacional
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macOS"
else
    OS="Linux"
fi

echo "💻 Sistema detectado: $OS"
echo ""

echo "🔧 Executando comandos para monitoramento..."
echo ""

echo "--- ITEM A: Monitoramento Inicial (sem vídeo) ---"
if [[ "$OS" == "macOS" ]]; then
    echo "Comando macOS: top (pressione 'q' para sair)"
    echo "Aguarde 3 segundos antes de abrir o top..."
    sleep 3
    top -l 1
else
    echo "Comando Linux: htop (pressione 'q' para sair)"
    echo "Aguarde 3 segundos antes de abrir o htop..."
    sleep 3
    htop
fi
echo ""

echo "--- ITEM B: Atividade de Disco Inicial ---"
if [[ "$OS" == "macOS" ]]; then
    echo "Comando macOS: iostat (mostrando atividade de I/O)"
    iostat 1 5
else
    echo "Comando Linux: sudo iotop"
    echo "Você pode ser solicitado a inserir sua senha..."
    sudo iotop
fi
echo ""

echo "⚠️  IMPORTANTE: Para os itens C e D, você deve:"
echo "1. Abrir um vídeo longo em resolução 1080p"
echo "2. Repetir as capturas dos itens A e B"
echo "3. Comparar o consumo antes e durante o vídeo"
echo ""

echo "💡 Comandos específicos para cada sistema:"
if [[ "$OS" == "macOS" ]]; then
    echo "   top -l 1                # CPU e memória"
    echo "   iostat 1 5              # Atividade de disco"
    echo "   Activity Monitor        # Interface gráfica"
else
    echo "   htop                    # CPU e memória"
    echo "   sudo iotop              # Atividade de disco"
    echo "   resmon                  # Para Windows"
fi
echo ""

echo "✅ Comandos executados!"
echo ""
echo "📝 Próximos passos:"
echo "1. Abra vídeo em 1080p no YouTube"
echo "2. Execute novamente os comandos de monitoramento"
echo "3. Compare as diferenças de consumo"
echo "4. Analise o impacto da decodificação de vídeo"
echo ""
echo "📚 Conceitos importantes desta prática:"
echo "- Monitoramento de recursos em tempo real"
echo "- Impacto de aplicações multimídia"
echo "- Buffer de vídeo e streaming"
echo "- Operações de E/S intensivas"