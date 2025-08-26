# Script auxiliar para Windows - Todas as Práticas
# Infraestrutura de Sistemas Computacionais
# Execute no PowerShell como Administrador

Write-Host "=========================================" -ForegroundColor Green
Write-Host "INFRAESTRUTURA - FASE 1 (Windows)" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""

Write-Host "📋 Preparação Inicial:" -ForegroundColor Yellow
Write-Host "- Abra seu navegador com 3 abas (PUCRS, notícias, YouTube)"
Write-Host "- Execute este script como Administrador"
Write-Host ""

# PRÁTICA 1
Write-Host "🔧 PRÁTICA 1: Análise Geral do Sistema" -ForegroundColor Cyan
Write-Host "Comando: Abrir Gerenciador de Tarefas"
Write-Host "1. Pressione Ctrl+Shift+Esc"
Write-Host "2. Vá para aba 'Desempenho'"
Write-Host "3. Clique em 'CPU'"
Write-Host "📸 CAPTURE esta tela para Prática 1 - Item A"
Write-Host ""

# PRÁTICA 2
Write-Host "🔧 PRÁTICA 2: Gerenciamento de Armazenamento" -ForegroundColor Cyan
Write-Host ""

Write-Host "--- ITEM A: Informações de Volume ---"
Get-Volume
Write-Host ""

Write-Host "--- ITEM B: Informações de Partições ---"
Get-Partition
Write-Host ""

Write-Host "--- ITEM D: Uso de Memória Virtual ---"
Get-CimInstance -ClassName Win32_PageFileUsage | Select-Object Name, CurrentUsage, AllocatedBaseSize, PeakUsage
Write-Host ""

Write-Host "💡 Para Gerenciamento de Disco (Item B alternativo):"
Write-Host "1. Pressione Win+R"
Write-Host "2. Digite: diskmgmt.msc"
Write-Host "3. Pressione Enter"
Write-Host ""

# PRÁTICA 3
Write-Host "🔧 PRÁTICA 3: Análise de Processos" -ForegroundColor Cyan
Write-Host ""

Write-Host "--- ITEM A: Redirecionamento ---"
Write-Host "Comando: dir C:\Windows | findstr /i '.log'"
dir C:\Windows | findstr /i ".log"
Write-Host ""

Write-Host "💡 Para Process Explorer (Item F):"
Write-Host "1. Baixe Process Explorer do Microsoft Sysinternals"
Write-Host "2. Identifique processo filho do navegador"
Write-Host "3. Clique direito > Kill Process"
Write-Host ""

# PRÁTICA 4
Write-Host "🔧 PRÁTICA 4: Monitoramento de Recursos" -ForegroundColor Cyan
Write-Host ""

Write-Host "💡 Para Monitor de Recursos:"
Write-Host "1. Digite 'resmon' no menu Iniciar"
Write-Host "2. Execute como Administrador"
Write-Host "3. Vá para abas CPU, Memória e Disco"
Write-Host "4. Marque processos do navegador"
Write-Host ""

Write-Host "✅ Scripts PowerShell executados!" -ForegroundColor Green
Write-Host ""
Write-Host "📝 Próximos passos:" -ForegroundColor Yellow
Write-Host "1. Execute as ferramentas gráficas conforme instruções"
Write-Host "2. Capture todas as telas necessárias"
Write-Host "3. Edite as imagens com setas e círculos"
Write-Host "4. Preencha o template de relatório"
Write-Host ""
Write-Host "📚 Ferramentas importantes no Windows:" -ForegroundColor Yellow
Write-Host "- Task Manager (Ctrl+Shift+Esc)"
Write-Host "- Resource Monitor (resmon)"
Write-Host "- Disk Management (diskmgmt.msc)"
Write-Host "- Process Explorer (download Sysinternals)"
Write-Host "- PowerShell (Win+X > PowerShell Admin)"