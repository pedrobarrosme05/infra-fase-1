# PRÁTICA 4: Monitoramento de Recursos

## 🎯 Objetivo
Utilizar ferramentas de monitoramento para analisar o consumo de CPU, memória e disco pelo navegador, especialmente durante a reprodução de vídeos.

## 📋 Preparação
- Mantenha o navegador aberto com as 3 abas
- Prepare um vídeo longo em resolução 1080p para gerar carga

## 🔧 Comandos a Executar

### A. Monitoramento Inicial (sem vídeo)

#### Linux
```bash
htop
```

#### Windows
1. Execute o Monitor de Recursos (resmon)
2. Aba "CPU" ou "Memória"
3. Selecione processos do navegador (marque caixinhas)

### B. Atividade de Disco Inicial

#### Linux
```bash
sudo iotop
```

#### Windows
1. Monitor de Recursos (resmon)
2. Aba "Disco"
3. Filtre pelos processos do navegador

### C. Monitoramento com Vídeo
1. Abra vídeo longo em 1080p
2. Repita captura do item A

### D. Atividade de Disco com Vídeo
1. Mantenha vídeo executando
2. Repita captura do item B

## 📝 Itens a Responder

### A. Monitoramento Inicial
- [ ] Executar comandos conforme SO
- [ ] Capturar tela editada (baseline)

### B. Atividade de Disco Inicial
- [ ] Executar comandos conforme SO
- [ ] Capturar tela editada (baseline)

### C. Monitoramento com Vídeo
- [ ] Abrir vídeo 1080p
- [ ] Capturar tela editada (com carga)

### D. Atividade de Disco com Vídeo
- [ ] Manter vídeo executando
- [ ] Capturar tela editada (com carga)

### E. Análise de E/S
- [ ] Explicar atividade de leitura/escrita
- [ ] Relacionar com funcionamento do navegador

### F. Mudanças na CPU e Memória
- [ ] Comparar capturas antes/durante vídeo
- [ ] Identificar maior consumidor e PID
- [ ] Justificar demanda de decodificação de vídeo

### G. Uso de Memória RAM
- [ ] Analisar aumento significativo
- [ ] Explicar conceito de buffer de vídeo

### H. Atividade de Disco
- [ ] Comparar comportamento antes/durante
- [ ] Justificar comportamento observado

### I. Conexão com Swap/Paginação
- [ ] Conectar dados das Práticas 2 e 4
- [ ] Identificar onde ocorreria paginação

## 💡 Conceitos Relacionados
- Monitoramento de recursos do sistema
- Decodificação e renderização de vídeo
- Buffer de streaming
- Operações de E/S
- Paginação e memória virtual