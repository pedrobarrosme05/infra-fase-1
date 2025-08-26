# PRÁTICA 3: Análise de Processos

## 🎯 Objetivo
Investigar o funcionamento interno de um navegador de internet, analisando sua estrutura de processos e threads. Testar o encerramento seletivo de processos para observar como o sistema lida com falhas.

## 🔧 Comandos a Executar

### A. Pipes e Redirecionamento

#### Linux
```bash
ls -l /etc | grep .conf
```

#### Windows
```cmd
dir C:\Windows | findstr /i ".log"
```

### C. Gerenciador de Tarefas do Navegador
1. No navegador: Mais Ferramentas > Gerenciador de Tarefas
2. Ordenar por "Uso de CPU" (maior no topo)
3. Destacar processo que mais consome CPU

### F. Terminação de Processos

#### Linux
```bash
# Identificar PID com pstree, depois:
kill <PID1>
kill -s 9 <PID2>
```

#### Windows
1. Fechar uma aba pelo "x"
2. Process Explorer > processo filho > Kill Process
3. Capturar aba que travou

## 📝 Itens a Responder

### A. Pipes e Redirecionamento
- [ ] Executar comandos conforme SO
- [ ] Capturar tela editada

### B. Conceito de Pipe
- [ ] Explicar como saída serve de entrada
- [ ] Identificar conceito de redirecionamento

### C. Gerenciador de Tarefas do Navegador
- [ ] Capturar tela com maior consumidor CPU destacado

### D. Análise de Consumo de CPU
- [ ] Justificar por que processo consome mais CPU

### E. Múltiplas Threads
- [ ] Explicar por que navegador tem várias threads

### F. Terminação de Processos
- [ ] Executar comandos/ações conforme SO
- [ ] Capturar aba que travou

### G. SIGTERM vs SIGKILL
- [ ] Explicar diferença entre terminação normal e forçada
- [ ] Relacionar com gerenciamento de processos

### H. Estabilidade do Navegador
- [ ] Explicar por que navegador não fechou completamente

## 💡 Conceitos Relacionados
- Pipes e redirecionamento de E/S
- Arquitetura multiprocesso de navegadores
- Sinais do sistema (SIGTERM, SIGKILL)
- Isolamento de processos
- Gerenciamento de falhas