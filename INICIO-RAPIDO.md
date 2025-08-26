# 🚀 Guia de Início Rápido - Infraestrutura Fase 1

## ⚡ Execução Rápida

### Para Linux/macOS:
```bash
# 1. Navegue até o diretório do projeto
cd /caminho/para/infra-fase-1

# 2. Execute todas as práticas automaticamente
./scripts/executar-todas-praticas.sh

# OU execute individualmente:
./scripts/pratica1-linux.sh
./scripts/pratica2-linux.sh
./scripts/pratica3-linux.sh
./scripts/pratica4-linux.sh
```

### Para Windows:
```powershell
# Execute no PowerShell como Administrador
./scripts/todas-praticas-windows.ps1
```

## 📋 Checklist Antes de Começar

- [ ] **Navegador aberto** com 3 abas:
  - Portal da PUCRS
  - Site de notícias  
  - Vídeo no YouTube

- [ ] **Sistema preparado**:
  - Linux: `htop` e `iotop` instalados
  - Windows: Executar como Administrador
  - **macOS**: Scripts adaptados automaticamente

- [ ] **Software de edição** para capturas de tela

## 🍎 Adaptações para macOS

Os scripts foram adaptados para detectar automaticamente o macOS e usar comandos nativos:

### Comandos Equivalentes macOS
| Linux | macOS | Função |
|-------|--------|---------|
| `lscpu` | `sysctl machdep.cpu.*` | Info da CPU |
| `htop` | `top` | Monitor de processos |
| `iotop` | `iostat` | Monitor de I/O |
| `free -h` | `vm_stat`, `sysctl vm.swapusage` | Info de memória |
| `lsblk` | `diskutil list` | Lista de discos |
| `fdisk -l` | `diskutil info /` | Info de partições |

### Ferramentas Gráficas macOS
- **Activity Monitor** → Monitoramento de processos
- **Disk Utility** → Gerenciamento de discos
- **System Information** → Informações do hardware

## 📁 Onde Salvar as Capturas

```
capturas/
├── pratica-1/
│   ├── item-a-cpu-info.png
│   ├── item-a-activity-monitor.png
│   └── analises.md
├── pratica-2/
│   ├── item-a-disk-usage.png
│   ├── item-b-disk-utility.png
│   ├── item-d-memory-info.png
│   └── analises.md
├── pratica-3/
│   ├── item-a-pipes.png
│   ├── item-c-browser-tasks.png
│   ├── item-f-process-kill.png
│   └── analises.md
└── pratica-4/
    ├── item-a-top-baseline.png
    ├── item-b-iostat-baseline.png
    ├── item-c-top-video.png
    ├── item-d-iostat-video.png
    └── analises.md
```

## ✏️ Como Editar as Capturas

1. **Setas vermelhas** → apontar dados específicos
2. **Círculos** → destacar processos importantes  
3. **Caixas de texto** → explicar valores
4. **Qualidade alta** → mínimo 1080p

## 📝 Preenchimento do Relatório

1. **Use o template**: `docs/template-relatorio.md`
2. **Copie para**: `relatorio-final.md`
3. **Substitua os placeholders** `[...]`
4. **Conecte com teoria** (mín. 3 linhas por análise)

## 🆘 Resolução de Problemas

### Linux
```bash
# Se htop não estiver instalado
sudo apt install htop

# Se iotop não estiver instalado  
sudo apt install iotop

# Permissões para scripts
chmod +x scripts/*.sh
```

### macOS
```bash
# Permissões para scripts
chmod +x scripts/*.sh

# Se pstree não estiver disponível (opcional)
brew install pstree

# Para mais informações detalhadas do sistema
system_profiler SPHardwareDataType
system_profiler SPStorageDataType
```

### Windows
- Execute PowerShell como **Administrador**
- Baixe **Process Explorer** (Sysinternals)
- Configure **ExecutionPolicy** se necessário:
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```

## 📚 Recursos de Apoio

- **Conceitos**: `docs/referencias.md`
- **Comandos**: Cada `praticas/pratica-X/README.md`
- **Template**: `docs/template-relatorio.md`

## ✅ Critérios de Avaliação

- **Capturas (30%)**: Qualidade, edição, relevância
- **Análise (50%)**: Fundamentação teórica, conexões
- **Conclusões (20%)**: Síntese, aplicação prática

## 🎯 Dicas de Sucesso

1. **Execute passo a passo** - não tenha pressa
2. **Capture tudo** - é melhor ter mais do que menos
3. **Analise profundamente** - conecte sempre com teoria
4. **Revise o relatório** - verifique ortografia e coerência
5. **Teste os scripts** - execute uma prática como teste primeiro

## 🖥️ Diferenças por Sistema

### macOS (recomendado para este projeto)
✅ **Scripts adaptados automaticamente**
✅ **Comandos nativos do sistema**
✅ **Ferramentas gráficas integradas**

### Linux
✅ **Scripts nativos**
✅ **Comandos tradicionais**
⚠️ **Pode precisar instalar htop/iotop**

### Windows
✅ **Scripts PowerShell**
⚠️ **Requer privilégios de Administrador**
⚠️ **Algumas ferramentas precisam ser baixadas**

---

**Boa sorte com seu projeto! 🎓**

*Em caso de dúvidas, consulte `docs/referencias.md` ou os READMEs individuais de cada prática.*