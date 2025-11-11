# PRÁTICA 2: Análise de Processos do Navegador

## 🎯 Objetivo
Investigar o funcionamento interno de um navegador de internet, analisando sua estrutura de processos e threads. Testar o encerramento seletivo de processos para observar como o sistema lida com falhas.

## 📋 Preparação
**IMPORTANTE:** Antes de iniciar:
- ✅ Abra seu navegador com **3 abas diferentes:**
  - Portal da PUCRS (https://www.pucrs.br)
  - Um site de notícias
  - Um vídeo no YouTube

## 🔧 Comandos e Ações

### A. Processo com Maior Uso de CPU

**No Navegador:**
1. Abra o Gerenciador de Tarefas do navegador:
   - Chrome/Edge: **Shift + Esc** ou Menu → Mais Ferramentas → Gerenciador de Tarefas
   - Firefox: Menu → Mais → Gerenciador de Tarefas
2. Clique na coluna **"CPU"** para ordenar do maior para menor
3. **Capture a tela** e marque o processo com maior consumo

### B. Análise do Maior Consumidor de CPU
- Identifique qual processo/aba está consumindo mais CPU
- Justifique tecnicamente o motivo

### C. Processo com Maior Uso de Memória

**No Navegador:**
1. No Gerenciador de Tarefas do navegador
2. Clique na coluna **"Memória"** para ordenar do maior para menor
3. **Capture a tela** e marque o processo com maior consumo

### D. Análise do Maior Consumidor de Memória
- Identifique qual processo/aba está consumindo mais memória
- Justifique tecnicamente o motivo

### E. Comparação CPU vs Memória
- Compare se o processo que mais consome CPU é o mesmo que consome mais memória
- Explique as diferenças (se houver)

### F. Arquitetura Multiprocesso
- Explique por que o navegador tem vários processos filho

### G. Teste de Terminação de Processos

#### macOS/Linux
```bash
# 1. Identifique PIDs de 2 abas no Gerenciador de Tarefas do navegador

# 2. Enviar SIGTERM (terminação graceful)
kill -15 <PID_ABA1>

# 3. Observar comportamento da aba

# 4. Enviar SIGKILL (terminação forçada)
kill -9 <PID_ABA2>

# 5. Observar mensagem "Ah, não!" ou "Aw, Snap!"
```

#### Windows
**Nota:** Baixe o [Process Explorer](https://learn.microsoft.com/en-us/sysinternals/downloads/process-explorer)

```
1. Identifique PIDs de 2 abas no Gerenciador de Tarefas do navegador
2. Feche a primeira aba pelo "x" (simula SIGTERM)
3. No Process Explorer, encontre o PID da segunda aba
4. Clique com botão direito → "Kill Process" (simula SIGKILL)
5. Observe a mensagem "Ah, não!" na aba
```

### H. Diferença entre SIGTERM e SIGKILL
- Explique a diferença fundamental entre os dois sinais
- Relacione com gerenciamento de processos

### I. Isolamento de Falhas
- O navegador fechou completamente? Por quê?
- Explique o conceito de isolamento de processos

## 📝 Itens a Responder

### Checklist da Prática 2
- [ ] **Item A:** Captura do Gerenciador de Tarefas ordenado por CPU
- [ ] **Item B:** Justificativa do maior consumidor de CPU
- [ ] **Item C:** Captura do Gerenciador de Tarefas ordenado por Memória
- [ ] **Item D:** Justificativa do maior consumidor de memória
- [ ] **Item E:** Comparação CPU vs Memória (trade-off)
- [ ] **Item F:** Explicação da arquitetura multiprocesso
- [ ] **Item G:** Capturas de SIGTERM e SIGKILL
- [ ] **Item H:** Diferença entre sinais de terminação
- [ ] **Item I:** Análise de isolamento de falhas

## 💡 Conceitos Relacionados

### Gerenciamento de Processos
- Criação e terminação de processos
- Hierarquia pai-filho (process tree)
- Estados de processo (running, ready, waiting, terminated)
- Sinais (SIGTERM, SIGKILL, SIGCHLD)
- Processos zombie

### Arquitetura Multiprocesso
- Isolamento de segurança (sandboxing)
- Fault isolation (isolamento de falhas)
- Paralelismo real vs concorrência
- IPC (Inter-Process Communication)

### Gerenciamento de Recursos
- CPU-bound vs Memory-bound
- Escalonamento de processos
- Priorização de processos
- Context switching

### Sinais do Sistema
- **SIGTERM (15):** Terminação graceful (catchable)
- **SIGKILL (9):** Terminação forçada (uncatchable)
- **SIGCHLD:** Notificação de morte de processo filho
- **SIGHUP, SIGINT, SIGQUIT:** Outros sinais comuns

## 🎓 Aprendizados Esperados

Ao completar esta prática, você deverá compreender:

1. **Por que navegadores modernos usam múltiplos processos**
   - Segurança (sandboxing)
   - Estabilidade (fault isolation)
   - Performance (paralelismo)

2. **Diferença entre CPU-bound e Memory-bound**
   - Processo GPU: alta CPU, baixa memória
   - Processo Renderer: alta memória, baixa CPU

3. **Como sinais controlam processos**
   - SIGTERM permite cleanup graceful
   - SIGKILL força terminação imediata
   - Processo pai monitora filhos (SIGCHLD)

4. **Isolamento de processos na prática**
   - Uma aba trava, outras continuam
   - Memória isolada por processo
   - Recursos liberados automaticamente

## 📚 Referências

- [Chrome Multi-Process Architecture](https://www.chromium.org/developers/design-documents/multi-process-architecture/)
- [Process Management in Unix/Linux](https://man7.org/linux/man-pages/man7/signal.7.html)
- [Signals and Process Control](https://man7.org/linux/man-pages/man2/kill.2.html)

---

**💡 Dica:** As capturas de tela devem ser editadas com círculos, setas e texto para destacar exatamente os elementos solicitados em cada item!