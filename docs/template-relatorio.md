# Template de Relatório - Infraestrutura de Sistemas Computacionais

## Informações do Projeto
- **Fase**: 1 (Sistemas Operacionais)
- **Data**: [Data de execução]
- **Sistema Operacional**: [Windows/Linux/macOS com VM]
- **Navegador Utilizado**: [Chrome/Firefox/Edge]

---

## PRÁTICA 1: Análise Geral do Sistema

### Item A - Comandos Executados
**Linux:**
```bash
lscpu
htop
```

**Windows:**
- Gerenciador de Tarefas > Desempenho > CPU

#### 📸 Captura de Tela
![Captura Prática 1A](../capturas/pratica-1/item-a.png)

### Item B - Análise da CPU
**Sockets**: [número]
**Núcleos**: [número] 
**Processadores Lógicos**: [número]

#### 📝 Análise e Resposta
[Sua análise aqui - mínimo 3 linhas conectando com teoria vista em aula]

### Item C - Níveis de Cache
**L1**: [tamanho]
**L2**: [tamanho]
**L3**: [tamanho]

#### 📝 Análise e Resposta
[Explicar qual cache é mais rápido/lento e por quê - conectar com hierarquia de memória]

### Item D - Threads por Processo
**Média**: [cálculo]

#### 📝 Análise e Resposta
[O que isso indica sobre o tipo de tarefas executadas]

### Item E - Conceitos Fundamentais
#### 📝 Análise e Resposta
[Definir processo e thread, explicar por que threads > processos]

---

## PRÁTICA 2: Gerenciamento de Armazenamento

### Item A - Espaço em Disco
**Linux:**
```bash
df -h
```

**Windows:**
- Explorador > Este Computador > Propriedades do disco C:
- OU: `Get-Volume`

#### 📸 Captura de Tela
![Captura Prática 2A](../capturas/pratica-2/item-a.png)

### Item B - Partições do Disco
**Linux:**
```bash
lsblk
sudo fdisk -l
```

**Windows:**
- Win+R > diskmgmt.msc
- OU: `Get-Partition`

#### 📸 Captura de Tela
![Captura Prática 2B](../capturas/pratica-2/item-b.png)

### Item C - Análise de Partições
#### 📝 Análise e Resposta
[Identificar partição não-primária e explicar sua finalidade]

### Item D - Memória RAM e Swap
**Linux:**
```bash
free -h
swapon --show
```

**Windows:**
- Configurações avançadas do sistema > Desempenho > Avançado > Memória virtual
- OU: `Get-CimInstance -ClassName Win32_PageFileUsage`

#### 📸 Captura de Tela
![Captura Prática 2D](../capturas/pratica-2/item-d.png)

### Item E - Análise de Memória Virtual
#### 📝 Análise e Resposta
[Onde o SO escreveria dados se RAM ficasse cheia - conectar as duas capturas]

### Item F - Análise de Hibernação
#### 📝 Análise e Resposta
[Avaliar se há espaço suficiente para arquivo de hibernação]

---

## PRÁTICA 3: Análise de Processos

### Item A - Pipes e Redirecionamento
**Linux:**
```bash
ls -l /etc | grep .conf
```

**Windows:**
```cmd
dir C:\Windows | findstr /i ".log"
```

#### 📸 Captura de Tela
![Captura Prática 3A](../capturas/pratica-3/item-a.png)

### Item B - Conceito de Pipe
#### 📝 Análise e Resposta
[Explicar como funciona o redirecionamento de fluxos de dados]

### Item C - Gerenciador de Tarefas do Navegador
#### 📸 Captura de Tela
![Captura Prática 3C](../capturas/pratica-3/item-c.png)

### Item D - Análise de Consumo de CPU
#### 📝 Análise e Resposta
[Justificar por que determinado processo consome mais CPU]

### Item E - Múltiplas Threads
#### 📝 Análise e Resposta
[Explicar por que navegador tem várias threads]

### Item F - Terminação de Processos
**Linux:**
```bash
kill <PID1>
kill -s 9 <PID2>
```

**Windows:**
- Process Explorer > Kill Process

#### 📸 Captura de Tela
![Captura Prática 3F](../capturas/pratica-3/item-f.png)

### Item G - SIGTERM vs SIGKILL
#### 📝 Análise e Resposta
[Explicar diferença entre terminação normal e forçada]

### Item H - Estabilidade do Navegador
#### 📝 Análise e Resposta
[Explicar por que navegador não fechou completamente]

---

## PRÁTICA 4: Monitoramento de Recursos

### Item A - Monitoramento Inicial
**Linux:**
```bash
htop
```

**Windows:**
- Monitor de Recursos (resmon) > CPU/Memória

#### 📸 Captura de Tela
![Captura Prática 4A](../capturas/pratica-4/item-a.png)

### Item B - Atividade de Disco
**Linux:**
```bash
sudo iotop
```

**Windows:**
- Monitor de Recursos > Disco

#### 📸 Captura de Tela
![Captura Prática 4B](../capturas/pratica-4/item-b.png)

### Item C - Monitoramento com Vídeo
#### 📸 Captura de Tela
![Captura Prática 4C](../capturas/pratica-4/item-c.png)

### Item D - Atividade de Disco com Vídeo
#### 📸 Captura de Tela
![Captura Prática 4D](../capturas/pratica-4/item-d.png)

### Item E - Análise de E/S
#### 📝 Análise e Resposta
[Explicar atividade de leitura/escrita relacionada ao navegador]

### Item F - Mudanças na CPU e Memória
**PID do maior consumidor**: [número]
#### 📝 Análise e Resposta
[Explicar por que decodificação de vídeo exige tanto do processador]

### Item G - Uso de Memória RAM
#### 📝 Análise e Resposta
[Explicar conceito de buffer de vídeo]

### Item H - Atividade de Disco
#### 📝 Análise e Resposta
[Comparar comportamento antes e durante reprodução]

### Item I - Conexão com Swap/Paginação
#### 📝 Análise e Resposta
[Conectar dados das Práticas 2 e 4 sobre paginação]

---

## 📊 Conclusões Gerais

### Principais Aprendizados
- [Listar principais conceitos aplicados]
- [Conexões entre teoria e prática]
- [Insights sobre funcionamento do sistema]

### Dificuldades Encontradas
- [Listar desafios e como foram superados]

### Aplicação Prática
- [Como os conhecimentos podem ser aplicados]