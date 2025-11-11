#!/bin/bash
# Script auxiliar para Prática 2 - Análise de Processos do Navegador
# Infraestrutura de Sistemas Computacionais - macOS

echo "========================================="
echo "PRÁTICA 2: Análise de Processos do Navegador"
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

echo "📋 PREPARAÇÃO OBRIGATÓRIA:"
echo "Antes de continuar, certifique-se de que:"
echo "✅ Navegador está aberto (Chrome, Safari, Firefox ou Edge)"
echo "✅ 3 abas abertas:"
echo "   1. Portal da PUCRS (https://www.pucrs.br)"
echo "   2. Site de notícias"
echo "   3. Vídeo no YouTube"
echo ""
read -p "Pressione ENTER quando estiver pronto..."
echo ""

# Detectar qual navegador está rodando
echo "🔍 Detectando navegadores em execução..."
echo ""

NAVEGADOR=""
if pgrep -x "Google Chrome" > /dev/null; then
    NAVEGADOR="Google Chrome"
    PROCESSO_CMD="Chrome"
elif pgrep -x "Safari" > /dev/null; then
    NAVEGADOR="Safari"
    PROCESSO_CMD="Safari"
elif pgrep -x "Firefox" > /dev/null; then
    NAVEGADOR="Firefox"
    PROCESSO_CMD="firefox"
elif pgrep -x "Microsoft Edge" > /dev/null; then
    NAVEGADOR="Microsoft Edge"
    PROCESSO_CMD="Microsoft Edge"
fi

if [ -z "$NAVEGADOR" ]; then
    echo "❌ Nenhum navegador detectado! Por favor, abra um navegador."
    exit 1
fi

echo "✅ Navegador detectado: $NAVEGADOR"
echo ""

echo "🔧 Coletando dados do navegador..."
echo ""

echo "--- ANÁLISE DE PROCESSOS DO $NAVEGADOR ---"
echo ""

if [[ "$NAVEGADOR" == "Google Chrome" ]]; then
    echo "Processos do Chrome (ordenados por CPU):"
    ps aux | grep -i "Google Chrome" | grep -v grep | sort -k3 -r | head -10
    echo ""
    
    echo "Processos do Chrome (ordenados por Memória):"
    ps aux | grep -i "Google Chrome" | grep -v grep | sort -k4 -r | head -10
    echo ""
    
    echo "Total de processos do Chrome:"
    ps aux | grep -i "Google Chrome" | grep -v grep | wc -l
    echo ""
    
    echo "📊 Breakdown por tipo de processo:"
    echo "- Processo Principal (Browser):"
    ps aux | grep "Google Chrome.app/Contents/MacOS/Google Chrome$" | grep -v grep
    echo ""
    
    echo "- Processo GPU:"
    ps aux | grep "Chrome Helper (GPU)" | grep -v grep
    echo ""
    
    echo "- Processos Renderer (abas):"
    ps aux | grep "Chrome Helper (Renderer)" | grep -v grep | head -5
    
elif [[ "$NAVEGADOR" == "Safari" ]]; then
    echo "Processos do Safari:"
    ps aux | grep -i "Safari" | grep -v grep | sort -k3 -r
    
elif [[ "$NAVEGADOR" == "Firefox" ]]; then
    echo "Processos do Firefox:"
    ps aux | grep -i "firefox" | grep -v grep | sort -k3 -r
fi

echo ""
echo "========================================="
echo ""

echo "📸 INSTRUÇÕES PARA CAPTURAS DE TELA:"
echo ""
echo "ITEM A - Maior consumidor de CPU:"
if [[ "$NAVEGADOR" == "Google Chrome" ]]; then
    echo "1. Pressione Shift+Esc para abrir Gerenciador de Tarefas"
elif [[ "$NAVEGADOR" == "Safari" ]]; then
    echo "1. Use Activity Monitor (Cmd+Space → 'Activity Monitor')"
elif [[ "$NAVEGADOR" == "Firefox" ]]; then
    echo "1. Menu → Mais → Gerenciador de Tarefas"
fi
echo "2. Ordene por 'CPU' (clique na coluna)"
echo "3. CAPTURE A TELA e marque com CÍRCULO VERMELHO o processo com maior CPU"
echo ""

echo "ITEM C - Maior consumidor de Memória:"
echo "1. No mesmo Gerenciador de Tarefas"
echo "2. Ordene por 'Memória' (clique na coluna)"
echo "3. CAPTURE A TELA e marque com CÍRCULO AZUL o processo com maior Memória"
echo ""

echo "========================================="
echo ""

echo "🧪 TESTE DE SINAIS (ITEM G):"
echo ""
echo "Agora vamos testar SIGTERM e SIGKILL"
echo ""

if [[ "$NAVEGADOR" == "Google Chrome" ]]; then
    echo "1. No Gerenciador de Tarefas do Chrome (Shift+Esc):"
    echo "   - Identifique 2 abas diferentes"
    echo "   - Anote os PIDs (números na coluna 'ID do Processo')"
    echo ""
    
    read -p "Digite o PID da primeira aba (para SIGTERM): " PID1
    read -p "Digite o PID da segunda aba (para SIGKILL): " PID2
    echo ""
    
    if [ ! -z "$PID1" ] && [ ! -z "$PID2" ]; then
        echo "⚠️  IMPORTANTE: Capture as telas ANTES de executar os comandos!"
        echo ""
        read -p "Pressione ENTER para executar SIGTERM no PID $PID1..."
        
        echo "Executando: kill -15 $PID1"
        kill -15 $PID1
        echo "✅ SIGTERM enviado"
        echo "   → Observe: A aba deve fechar normalmente"
        echo ""
        
        read -p "Pressione ENTER para executar SIGKILL no PID $PID2..."
        
        echo "Executando: kill -9 $PID2"
        kill -9 $PID2
        echo "✅ SIGKILL enviado"
        echo "   → Observe: A aba deve mostrar 'Ah, não!' ou 'Aw, Snap!'"
        echo ""
        
        echo "📸 CAPTURE A TELA mostrando a mensagem de erro!"
        echo "   Marque com CÍRCULO VERMELHO a mensagem 'Ah, não!'"
        echo ""
    else
        echo "❌ PIDs não fornecidos. Execute os comandos manualmente:"
        echo ""
        echo "# SIGTERM (terminação graceful):"
        echo "kill -15 <PID_DA_ABA1>"
        echo ""
        echo "# SIGKILL (terminação forçada):"
        echo "kill -9 <PID_DA_ABA2>"
    fi
else
    echo "Para $NAVEGADOR, execute manualmente:"
    echo ""
    echo "1. Identifique PIDs de 2 abas usando Activity Monitor"
    echo "2. No terminal, execute:"
    echo "   kill -15 <PID1>  # SIGTERM"
    echo "   kill -9 <PID2>   # SIGKILL"
fi

echo ""
echo "========================================="
echo ""

echo "✅ Script concluído!"
echo ""
echo "📝 Próximos passos:"
echo "1. Responda aos itens B, D, E, F, H e I no documento RESPOSTAS-PRATICAS.md"
echo "2. Insira as capturas de tela no template da PUCRS"
echo "3. Marque TODAS as capturas com círculos/setas/texto"
echo ""
echo "💡 Conceitos-chave desta prática:"
echo "- Arquitetura multiprocesso"
echo "- Isolamento de segurança (sandboxing)"
echo "- SIGTERM vs SIGKILL"
echo "- CPU-bound vs Memory-bound"
echo "- Fault isolation"
echo ""
echo "🎓 Bom trabalho!"