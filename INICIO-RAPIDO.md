# 🚀 INÍCIO RÁPIDO - Fase 1

## 📋 Preparação Inicial

### 1. Abra seu navegador com 3 abas:
- ✅ Portal da PUCRS: https://www.pucrs.br
- ✅ Site de notícias (qualquer um)
- ✅ Vídeo no YouTube (reproduzindo)

### 2. Tenha pronto:
- Terminal aberto
- Editor de imagens (para marcar capturas)
- Gerenciador de Tarefas do navegador (Shift+Esc no Chrome)

---

## 🎯 Execução Rápida

### PRÁTICA 1 - Análise Geral do Sistema

Execute no terminal:

```bash
# Dar permissão de execução
chmod +x scripts/pratica1-linux.sh

# Executar script
./scripts/pratica1-linux.sh
```

**Ou execute manualmente:**

```bash
# Informações da CPU
sysctl -a | grep machdep.cpu
sysctl -a | grep cache

# Contagem de processos e threads
ps -A | wc -l
ps -M | wc -l

# Listagem de arquivos
ls -l /etc
ls -l /etc | grep .conf
```

**📸 Capturas necessárias:**
- Terminal com outputs dos comandos
- **MARQUE:** núcleos, cache, processos, threads

**📝 Respostas:** Veja `RESPOSTAS-PRATICAS.md` itens B, C, D, E, G, H

---

### PRÁTICA 2 - Análise de Navegador

Execute no terminal:

```bash
# Dar permissão de execução
chmod +x scripts/pratica2-linux.sh

# Executar script (INTERATIVO)
./scripts/pratica2-linux.sh
```

O script vai:
1. ✅ Detectar seu navegador automaticamente
2. ✅ Mostrar processos ordenados por CPU e Memória
3. ✅ Guiar você no teste de SIGTERM e SIGKILL

**📸 Capturas necessárias:**

**ITEM A:** Gerenciador de Tarefas ordenado por CPU
- Marque com **CÍRCULO VERMELHO** o maior consumidor

**ITEM C:** Gerenciador de Tarefas ordenado por Memória
- Marque com **CÍRCULO AZUL** o maior consumidor

**ITEM G:** Terminal + Aba com erro
1. Antes: Gerenciador mostrando PIDs
2. Terminal executando `kill -15` e `kill -9`
3. Aba mostrando **"Ah, não!"** (marque com círculo)

**📝 Respostas:** Veja `RESPOSTAS-PRATICAS.md` itens B, D, E, F, H, I

---

## 📊 Checklist Completo

### Prática 1
- [ ] Executar comandos (Item A)
- [ ] Capturar terminal com outputs marcados
- [ ] Responder Item B (sockets, núcleos, lógicos)
- [ ] Responder Item C (cache L1, L2)
- [ ] Responder Item D (threads por processo)
- [ ] Responder Item E (processo vs thread)
- [ ] Capturar listagem de arquivos (Item F)
- [ ] Responder Item G (diferença entre comandos)
- [ ] Responder Item H (pipes e redirecionamento)

### Prática 2
- [ ] Capturar Gerenciador ordenado por CPU (Item A)
- [ ] Responder Item B (justificar maior CPU)
- [ ] Capturar Gerenciador ordenado por Memória (Item C)
- [ ] Responder Item D (justificar maior memória)
- [ ] Responder Item E (comparar CPU vs Memória)
- [ ] Responder Item F (arquitetura multiprocesso)
- [ ] Executar e capturar SIGTERM e SIGKILL (Item G)
- [ ] Responder Item H (diferença entre sinais)
- [ ] Responder Item I (isolamento de falhas)

---

## 📁 Organização dos Arquivos

### Onde estão as respostas?
```
RESPOSTAS-PRATICAS.md  ← TODAS AS RESPOSTAS PRONTAS
├── Prática 1 (Itens A-H)
└── Prática 2 (Itens A-I)
```

### Onde colocar as capturas?
```
capturas/
├── pratica-1/
│   ├── item-a-comandos-cpu.png
│   ├── item-f-listagem-arquivos.png
│   └── ...
└── pratica-2/
    ├── item-a-cpu.png
    ├── item-c-memoria.png
    ├── item-g-sigterm.png
    ├── item-g-sigkill.png
    └── ...
```

---

## 🎨 Dicas para Capturas de Tela

### ✅ FAÇA:
- Use círculos/setas **VERMELHAS** ou **AZUIS**
- Adicione texto explicativo
- Destaque exatamente o que foi pedido
- Capture tela inteira (mostra contexto)

### ❌ NÃO FAÇA:
- Capturas sem marcações
- Recortes muito pequenos
- Imagens borradas
- Esquecer de marcar elementos importantes

### Ferramentas recomendadas (macOS):
- **Cmd+Shift+4:** Captura de área
- **Cmd+Shift+5:** Captura com controles
- **Preview:** Editar imagens (Ferramentas → Anotar)
- **Skitch:** App gratuito para anotações

---

## 🆘 Comandos Úteis

### Ver processos do Chrome
```bash
ps aux | grep -i chrome | grep -v grep
```

### Ver processos ordenados por CPU
```bash
ps aux | sort -k3 -r | head -10
```

### Ver processos ordenados por Memória
```bash
ps aux | sort -k4 -r | head -10
```

### Encontrar PID de uma aba específica
```bash
# No Gerenciador do Chrome (Shift+Esc)
# Ou via terminal:
ps aux | grep "Chrome Helper (Renderer)"
```

### Testar sinais manualmente
```bash
# SIGTERM (graceful)
kill -15 <PID>

# SIGKILL (forçado)
kill -9 <PID>
```

---

## 📚 Documentos Importantes

1. **RESPOSTAS-PRATICAS.md** ← Copie as respostas daqui
2. **praticas/pratica-1/README.md** ← Instruções detalhadas
3. **praticas/pratica-2/README.md** ← Instruções detalhadas
4. **Template oficial da PUCRS** ← Cole suas respostas e capturas aqui

---

## ⚡ Atalhos do Gerenciador de Tarefas

### Google Chrome
- **Shift + Esc** → Gerenciador de Tarefas

### Outros navegadores
- **Firefox:** Menu → Mais → Gerenciador de Tarefas
- **Safari:** Activity Monitor do macOS (Cmd+Space → "Activity Monitor")
- **Edge:** Shift + Esc (mesmo do Chrome)

---

## 💡 Conceitos-Chave que Você Vai Aprender

### Prática 1
✅ Arquitetura de CPU (sockets, cores, threads)  
✅ Hierarquia de cache (L1, L2, L3)  
✅ Processo vs Thread  
✅ Pipes e redirecionamento I/O  

### Prática 2
✅ Arquitetura multiprocesso do Chrome  
✅ CPU-bound vs Memory-bound  
✅ SIGTERM vs SIGKILL  
✅ Isolamento de falhas (fault isolation)  
✅ Sandboxing e segurança  

---

## 🎓 Próximos Passos

1. ✅ Execute os scripts das práticas
2. ✅ Tire e edite as capturas de tela
3. ✅ Copie as respostas de `RESPOSTAS-PRATICAS.md`
4. ✅ Cole no template oficial da PUCRS
5. ✅ Revise se todas capturas estão marcadas
6. ✅ Entregue no prazo!

---

## 📞 Precisa de Ajuda?

### Problemas comuns:

**"Comando não encontrado"**
```bash
# Instale ferramentas (se necessário)
# No macOS, a maioria já vem instalada
```

**"Permissão negada ao executar script"**
```bash
chmod +x scripts/*.sh
```

**"Navegador não detectado"**
```bash
# Certifique-se que o navegador está aberto
# O script detecta: Chrome, Safari, Firefox, Edge
```

**"ps -M retorna valor errado"**
```bash
# No macOS, use este comando alternativo:
ps -M -o comm | wc -l
```

---

## ✨ Dica Final

**As respostas já estão prontas em `RESPOSTAS-PRATICAS.md`!**

Você só precisa:
1. Tirar as capturas de tela
2. Editar com marcações
3. Copiar as respostas para o template da PUCRS

Todas as respostas têm:
- ✅ Justificativas técnicas completas
- ✅ Referências aos conceitos de aula
- ✅ Exemplos práticos
- ✅ Analogias para facilitar entendimento
- ✅ Mínimo de 3 linhas (conforme exigido)

**Boa sorte! 🚀**