#!/bin/bash
# Script auxiliar para Prática 3 - Linux/macOS
# Infraestrutura de Sistemas Computacionais

echo "========================================="
echo "PRÁTICA 3: Análise de Processos"
echo "========================================="
echo ""

echo "📋 Preparação:"
echo "- Mantenha o navegador aberto com 3 abas"
echo "- Prepare o gerenciador de tarefas do navegador"
echo ""

# Detectar sistema operacional
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macOS"
else
    OS="Linux"
fi

echo "💻 Sistema detectado: $OS"
echo ""

echo "🔧 Executando comandos para análise de processos..."
echo ""

echo "--- ITEM A: Pipes e Redirecionamento ---"
if [[ "$OS" == "macOS" ]]; then
    echo "Comando macOS: ls -l /etc | grep .conf"
    ls -l /etc | grep .conf
else
    echo "Comando Linux: ls -l /etc | grep .conf"
    ls -l /etc | grep .conf
fi
echo ""

echo "--- ITEM F: Identificando processos do navegador ---"
echo "Comando: ps aux | grep -i [navegador]"
echo "Procure pelo seu navegador:"

if [[ "$OS" == "macOS" ]]; then
    echo ""
    echo "Safari:"
    ps aux | grep -i safari | grep -v grep | head -5
    echo ""
    echo "Chrome:"
    ps aux | grep -i chrome | grep -v grep | head -5
    echo ""
    echo "Firefox:"
    ps aux | grep -i firefox | grep -v grep | head -5
    echo ""
    echo "Árvore de processos (limitada):"
    pstree 2>/dev/null || ps -eo pid,ppid,comm | head -20
else
    echo ""
    echo "Árvore de processos completa:"
    pstree
    echo ""
    echo "Processos do navegador:"
    ps aux | grep -E "(chrome|firefox|safari)" | grep -v grep
fi
echo ""

echo "⚠️  ATENÇÃO: Para o Item F, você precisará:"
echo "1. Identificar PIDs de processos filhos do navegador"
if [[ "$OS" == "macOS" ]]; then
    echo "2. Executar: kill <PID1>"
    echo "3. Executar: kill -9 <PID2>"
    echo "4. Observar qual aba travou"
    echo ""
    echo "💡 Comandos específicos para macOS:"
    echo "   ps aux | grep -i chrome     # Para Chrome"
    echo "   ps aux | grep -i safari     # Para Safari"
    echo "   ps aux | grep -i firefox    # Para Firefox"
    echo "   kill 12345                 # SIGTERM (substitua pelo PID real)"
    echo "   kill -9 67890              # SIGKILL (substitua pelo PID real)"
    echo ""
    echo "💡 Use Activity Monitor para interface gráfica:"
    echo "   Applications > Utilities > Activity Monitor"
else
    echo "2. Executar: kill <PID1>"
    echo "3. Executar: kill -s 9 <PID2>"
    echo "4. Observar qual aba travou"
    echo ""
    echo "💡 Exemplo de comandos para Linux:"
    echo "   pstree | grep -i chrome    # Para Chrome"
    echo "   pstree | grep -i firefox   # Para Firefox"
    echo "   kill 12345                # SIGTERM (substitua pelo PID real)"
    echo "   kill -s 9 67890           # SIGKILL (substitua pelo PID real)"
fi
echo ""

echo "✅ Comandos básicos executados!"
echo ""
echo "📝 Próximos passos:"
echo "1. Abra o gerenciador de tarefas do navegador"
echo "2. Identifique o processo que mais consome CPU"
echo "3. Execute os comandos kill conforme instruções"
echo "4. Analise a diferença entre SIGTERM e SIGKILL"
echo ""
echo "📚 Conceitos importantes desta prática:"
echo "- Pipes e redirecionamento de E/S"
echo "- Arquitetura multiprocesso de navegadores"
echo "- Sinais do sistema (SIGTERM vs SIGKILL)"
echo "- Isolamento e recuperação de falhas"