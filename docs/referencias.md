# Referências e Recursos - Infraestrutura de Sistemas

## 📚 Bibliografia Recomendada

### Livros
- **Operating System Concepts** - Silberschatz, Galvin, Gagne
- **Modern Operating Systems** - Andrew S. Tanenbaum
- **Computer Systems: A Programmer's Perspective** - Bryant & O'Hallaron

### Documentação Oficial
- [Linux man pages](https://man7.org/linux/man-pages/)
- [Microsoft Windows Documentation](https://docs.microsoft.com/windows/)
- [PowerShell Documentation](https://docs.microsoft.com/powershell/)

## 🔧 Ferramentas por Sistema Operacional

### Linux
| Comando | Descrição | Uso |
|---------|-----------|-----|
| `lscpu` | Informações da CPU | `lscpu` |
| `htop` | Monitor de processos interativo | `htop` |
| `free` | Uso de memória | `free -h` |
| `df` | Espaço em disco | `df -h` |
| `lsblk` | Dispositivos de bloco | `lsblk` |
| `fdisk` | Partições de disco | `sudo fdisk -l` |
| `iotop` | Monitor de I/O | `sudo iotop` |
| `pstree` | Árvore de processos | `pstree` |
| `kill` | Terminar processos | `kill <PID>` |

### Windows
| Ferramenta | Descrição | Acesso |
|------------|-----------|--------|
| Task Manager | Gerenciador de Tarefas | Ctrl+Shift+Esc |
| Resource Monitor | Monitor de Recursos | `resmon` |
| Disk Management | Gerenciamento de Disco | `diskmgmt.msc` |
| Process Explorer | Explorador de Processos | Download Sysinternals |
| PowerShell | Shell de comando | Win+X > PowerShell |

### PowerShell Comandos Úteis
```powershell
# Informações de volume
Get-Volume

# Partições
Get-Partition

# Uso de memória virtual
Get-CimInstance -ClassName Win32_PageFileUsage

# Processos
Get-Process

# Informações do sistema
Get-ComputerInfo
```

## 🎯 Conceitos Fundamentais

### Gerenciamento de Processos
- **Processo**: Programa em execução com espaço de memória próprio
- **Thread**: Unidade básica de execução dentro de um processo
- **PID**: Process ID - identificador único de processo
- **Multitasking**: Capacidade de executar múltiplos processos
- **Context Switch**: Troca entre processos/threads

### Hierarquia de Memória
```
CPU Registers (mais rápido, menor capacidade)
    ↓
L1 Cache
    ↓
L2 Cache
    ↓
L3 Cache
    ↓
RAM
    ↓
Swap/Virtual Memory
    ↓
Storage (HDD/SSD) (mais lento, maior capacidade)
```

### Sinais do Sistema (Linux)
- **SIGTERM (15)**: Terminação graceful - permite cleanup
- **SIGKILL (9)**: Terminação forçada - mata imediatamente
- **SIGINT (2)**: Interrupção (Ctrl+C)
- **SIGSTOP (19)**: Para processo (não pode ser ignorado)

### Gerenciamento de E/S
- **Buffer**: Área temporária de armazenamento
- **Cache**: Dados frequentemente acessados mantidos em memória rápida
- **Paginação**: Transferência de dados entre RAM e disco
- **Swap**: Área de disco usada como extensão da RAM

## 🔍 Dicas para Análise

### Capturas de Tela
- Use setas vermelhas para destacar dados específicos
- Círculos para destacar processos importantes
- Caixas de texto para explicar valores
- Mantenha qualidade alta (pelo menos 1080p)

### Análise de Dados
- Compare valores antes/depois
- Calcule percentuais de mudança
- Identifique padrões e tendências
- Relacione sempre com teoria

### Conexões Teóricas
- Sempre mencione conceitos vistos em aula
- Use terminologia técnica correta
- Explique o "porquê" dos fenômenos observados
- Faça conexões entre diferentes práticas

## 🆘 Troubleshooting

### Problemas Comuns Linux
```bash
# Se htop não estiver instalado
sudo apt install htop

# Se iotop não estiver instalado
sudo apt install iotop

# Permissões para fdisk
sudo fdisk -l

# Se comando não for encontrado
which comando_name
```

### Problemas Comuns Windows
- **UAC**: Execute como Administrador se necessário
- **PowerShell**: Use versão 5.1 ou superior
- **Process Explorer**: Download do site oficial Microsoft Sysinternals
- **Permissões**: Alguns comandos requerem privilégios elevados

## 📊 Interpretação de Resultados

### CPU
- **Utilização alta**: Processamento intensivo
- **Múltiplos cores**: Paralelização
- **Cache miss**: Acesso à memória mais lenta

### Memória
- **RAM alta**: Aplicações carregadas
- **Swap ativo**: RAM insuficiente
- **Vazamentos**: Uso crescente sem liberação

### Disco
- **I/O alto**: Transferência de dados intensa
- **Latência**: Tempo de acesso
- **Throughput**: Taxa de transferência

## 🎓 Critérios de Avaliação

### Capturas (30%)
- Qualidade e clareza
- Edição adequada (setas, círculos)
- Dados corretos e relevantes

### Análise (50%)
- Fundamentação teórica
- Conexão com conceitos de aula
- Profundidade da análise
- Uso correto de terminologia

### Conclusões (20%)
- Síntese dos aprendizados
- Aplicação prática
- Reflexões pessoais