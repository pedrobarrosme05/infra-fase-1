# PRÁTICA 2: Gerenciamento de Armazenamento

## 🎯 Objetivo
Explorar como o sistema operacional organiza o armazenamento físico, particiona os discos e gerencia a memória RAM e virtual (swap).

## 🔧 Comandos a Executar

### A. Espaço em Disco

#### Linux
```bash
df -h
```

#### Windows
**Via Interface Gráfica:**
1. Explorador de Arquivos > Este Computador
2. Clique com botão direito no disco (C:) > Propriedades

**Via PowerShell:**
```powershell
Get-Volume
```

### B. Partições do Disco

#### Linux
```bash
lsblk
sudo fdisk -l
```

#### Windows
**Via Interface Gráfica:**
1. Win+R > digite `diskmgmt.msc` > Enter

**Via PowerShell:**
```powershell
Get-Partition
```

### D. Memória RAM e Swap

#### Linux
```bash
free -h
swapon --show
```

#### Windows
**Via Interface Gráfica:**
1. Configurações avançadas do sistema
2. Aba "Avançado" > Desempenho > Configurações
3. Aba "Avançado" > Memória virtual > Alterar

**Via PowerShell:**
```powershell
Get-CimInstance -ClassName Win32_PageFileUsage | Select-Object Name, CurrentUsage, AllocatedBaseSize, PeakUsage
```

## 📝 Itens a Responder

### A. Espaço em Disco
- [ ] Executar comandos conforme SO
- [ ] Capturar tela editada

### B. Lista de Partições
- [ ] Executar comandos conforme SO
- [ ] Capturar tela editada

### C. Análise de Partições
- [ ] Identificar partição não-primária
- [ ] Pesquisar e explicar finalidade

### D. Memória RAM e Swap
- [ ] Executar comandos conforme SO
- [ ] Capturar tela editada

### E. Análise de Memória Virtual
- [ ] Identificar onde SO escreveria se RAM cheia
- [ ] Conectar informações das capturas

### F. Análise de Hibernação
- [ ] Avaliar espaço para arquivo de hibernação
- [ ] Justificar com base no estado atual

## 💡 Conceitos Relacionados
- Sistemas de arquivos
- Particionamento de disco
- Hierarquia de memória
- Memória virtual e paginação
- Arquivo de hibernação/swap