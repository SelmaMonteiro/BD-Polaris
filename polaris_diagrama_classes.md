# Diagrama de Classes - Aplicativo Polaris

```
+-------------------+        +----------------------+        +---------------------+
|     Usuario       |        | PerfilNeurodivergente|        | ProfissionalSaude  |
+-------------------+        +----------------------+        +---------------------+
| -id: int          |<>------| -id: int             |        | -id: int            |
| -nome: String     |        | -idUsuario: int      |        | -nome: String       |
| -email: String    |        | -temTEA: boolean     |        | -especialidade: String|
| -senha: String    |        | -temTDAH: boolean    |        | -email: String      |
| -dataNascimento: Date|     | -temTAB: boolean     |        | -telefone: String   |
| -genero: String   |        | -outrosDiagnosticos: String|   | -codigoRegistro: String|
| -dataCadastro: Date|       | -dataAtualizacao: Date|       +----------^----------+
| -ultimoAcesso: Date|       +----------------------+                 |
| -ativo: boolean   |                                                 |
+--------^----------+                                                 |
         |                                                           |
         |                                                           |
         |                                                           |
         |                                                           |
+--------+----------+        +----------------------+        +--------+---------+
|  RegistroHumor    |        |   RegistroSono      |        | RelacionamentoProfissional|
+-------------------+        +----------------------+        +---------------------+
| -id: int          |        | -id: int             |        | -idUsuario: int     |
| -idUsuario: int   |        | -idUsuario: int      |        | -idProfissional: int|
| -nivelHumor: int  |        | -horaInicio: DateTime|        | -dataInicio: Date   |
| -descricao: String|        | -horaFim: DateTime   |        | -dataFim: Date      |
| -dataHora: DateTime|       | -qualidadeSono: int  |        | -permissaoCompartilhar: boolean|
| -fatoresInfluencia: String| | -interrupcoes: int   |        +---------------------+
+-------------------+        | -observacoes: String |
                             +----------------------+
                                                            +---------------------+
+-------------------+        +----------------------+        |     Relatorio       |
| AtividadeFisica   |        |    TempoTela        |        +---------------------+
+-------------------+        +----------------------+        | -id: int            |
| -id: int          |        | -id: int             |        | -idUsuario: int     |
| -idUsuario: int   |        | -idUsuario: int      |        | -tipoRelatorio: String|
| -tipoAtividade: String|    | -data: Date          |        | -dataInicio: Date   |
| -duracao: int     |        | -tempoTotal: int     |        | -dataFim: Date      |
| -intensidade: String|      | -categoriaApp: String|        | -dataGeracao: DateTime|
| -dataHora: DateTime|       | -impactoPercebido: String|    | -formato: String    |
| -caloriasEstimadas: int|   +----------------------+        | -compartilhadoCom: int|
| -observacoes: String|                                     | -observacoes: String |
+-------------------+                                        +---------------------+

+-------------------+        +----------------------+        +---------------------+
|   Medicamento     |        | RegistroMedicacao   |        |      Rotina         |
+-------------------+        +----------------------+        +---------------------+
| -id: int          |        | -id: int             |        | -id: int            |
| -nome: String     |<>------| -idUsuario: int      |        | -idUsuario: int     |
| -principioAtivo: String|   | -idMedicamento: int  |        | -nome: String       |
| -categoria: String|        | -dosagem: String     |        | -descricao: String  |
+-------------------+        | -unidade: String     |        | -horario: Time      |
                             | -frequencia: String  |        | -diasSemana: String |
                             | -horaPrevista: Time  |        | -prioridade: int    |
                             | -horaTomada: Time    |        | -ativo: boolean     |
                             | -dataInicio: Date    |        +----------^----------+
                             | -dataFim: Date       |                 |
                             | -observacoes: String |                 |
                             +----------------------+                 |
                                                                     |
+-------------------+        +----------------------+        +--------+---------+
|     Gatilho       |        | OcorrenciaGatilho   |        | RegistroRotina    |
+-------------------+        +----------------------+        +---------------------+
| -id: int          |<>------| -id: int             |        | -id: int            |
| -idUsuario: int   |        | -idGatilho: int      |        | -idRotina: int      |
| -descricao: String|        | -dataHora: DateTime  |        | -dataHora: DateTime |
| -categoria: String|        | -intensidade: int    |        | -concluido: boolean |
| -nivelImpacto: int|        | -duracao: int        |        | -observacoes: String|
| -estrategiasEnfrentamento: String| | -observacoes: String |  +---------------------+
| -dataIdentificacao: Date|  +----------------------+
+-------------------+

+-------------------+        +----------------------+        +---------------------+
|      Meta         |        | ConfiguracaoNotificacao|      | ConfiguracaoApp    |
+-------------------+        +----------------------+        +---------------------+
| -id: int          |        | -id: int             |        | -id: int            |
| -idUsuario: int   |        | -idUsuario: int      |        | -idUsuario: int     |
| -descricao: String|        | -tipoNotificacao: String|     | -tema: String       |
| -categoria: String|        | -ativo: boolean      |        | -tamanhoFonte: int  |
| -dataInicio: Date |        | -horarioInicio: Time |        | -contraste: boolean |
| -dataFim: Date    |        | -horarioFim: Time    |        | -modoFoco: boolean  |
| -status: String   |        | -frequencia: String  |        | -backupAutomatico: boolean|
| -progresso: int   |        | -som: boolean        |        | -frequenciaBackup: String|
| -prioridade: int  |        | -vibracao: boolean   |        +---------------------+
| -observacoes: String|      +----------------------+
+-------------------+
```

## Descrição das Classes

### Usuario
Representa o usuário do aplicativo, armazenando informações pessoais e de acesso.

**Atributos:**
- id: Identificador único do usuário
- nome: Nome completo do usuário
- email: Email do usuário (usado para login)
- senha: Senha criptografada
- dataNascimento: Data de nascimento
- genero: Gênero do usuário
- dataCadastro: Data de criação da conta
- ultimoAcesso: Data do último acesso ao aplicativo
- ativo: Indica se a conta está ativa

**Métodos:**
- cadastrar(): Cria uma nova conta
- autenticar(): Realiza login
- atualizarPerfil(): Atualiza informações do perfil
- recuperarSenha(): Inicia processo de recuperação de senha

### PerfilNeurodivergente
Armazena informações específicas sobre a neurodivergência do usuário.

**Atributos:**
- id: Identificador único do perfil
- idUsuario: Referência ao usuário
- temTEA: Indica se o usuário tem Transtorno do Espectro Autista
- temTDAH: Indica se o usuário tem Transtorno do Déficit de Atenção e Hiperatividade
- temTAB: Indica se o usuário tem Transtorno Afetivo Bipolar
- outrosDiagnosticos: Outros diagnósticos relevantes
- dataAtualizacao: Data da última atualização do perfil

**Métodos:**
- atualizar(): Atualiza informações do perfil
- obterRecomendacoes(): Retorna recomendações baseadas no perfil

### ProfissionalSaude
Representa um profissional de saúde que pode acompanhar o usuário.

**Atributos:**
- id: Identificador único do profissional
- nome: Nome completo do profissional
- especialidade: Área de especialização
- email: Email de contato
- telefone: Telefone de contato
- codigoRegistro: Código de registro profissional (CRM, CRP, etc.)

**Métodos:**
- cadastrar(): Cadastra um novo profissional
- visualizarRelatorios(): Acessa relatórios compartilhados

### RelacionamentoProfissional
Estabelece a relação entre usuário e profissional de saúde.

**Atributos:**
- idUsuario: Referência ao usuário
- idProfissional: Referência ao profissional
- dataInicio: Data de início do acompanhamento
- dataFim: Data de término do acompanhamento (se aplicável)
- permissaoCompartilhar: Indica se o usuário permite compartilhar dados

**Métodos:**
- autorizar(): Concede permissão para acesso aos dados
- revogar(): Remove permissão de acesso

### RegistroHumor
Armazena registros de humor do usuário.

**Atributos:**
- id: Identificador único do registro
- idUsuario: Referência ao usuário
- nivelHumor: Nível de humor em escala numérica
- descricao: Descrição textual do estado emocional
- dataHora: Data e hora do registro
- fatoresInfluencia: Fatores que influenciaram o humor

**Métodos:**
- registrar(): Cria um novo registro
- analisar(): Analisa padrões de humor

### RegistroSono
Armazena informações sobre o sono do usuário.

**Atributos:**
- id: Identificador único do registro
- idUsuario: Referência ao usuário
- horaInicio: Horário em que o usuário foi dormir
- horaFim: Horário em que o usuário acordou
- qualidadeSono: Avaliação da qualidade do sono
- interrupcoes: Número de interrupções durante o sono
- observacoes: Observações adicionais

**Métodos:**
- registrar(): Cria um novo registro
- calcularDuracao(): Calcula a duração total do sono
- analisarPadrao(): Analisa padrões de sono

### AtividadeFisica
Registra atividades físicas realizadas pelo usuário.

**Atributos:**
- id: Identificador único do registro
- idUsuario: Referência ao usuário
- tipoAtividade: Tipo de atividade realizada
- duracao: Duração em minutos
- intensidade: Nível de intensidade
- dataHora: Data e hora da atividade
- caloriasEstimadas: Estimativa de calorias queimadas
- observacoes: Observações adicionais

**Métodos:**
- registrar(): Cria um novo registro
- calcularCalorias(): Estima calorias queimadas

### TempoTela
Registra o tempo de uso de dispositivos eletrônicos.

**Atributos:**
- id: Identificador único do registro
- idUsuario: Referência ao usuário
- data: Data do registro
- tempoTotal: Tempo total em minutos
- categoriaApp: Categoria de aplicativo ou atividade
- impactoPercebido: Avaliação do impacto do uso

**Métodos:**
- registrar(): Cria um novo registro
- analisarUso(): Analisa padrões de uso

### Medicamento
Armazena informações sobre medicamentos.

**Atributos:**
- id: Identificador único do medicamento
- nome: Nome comercial do medicamento
- principioAtivo: Princípio ativo
- categoria: Categoria do medicamento

**Métodos:**
- cadastrar(): Cadastra um novo medicamento
- buscar(): Busca medicamentos por nome ou categoria

### RegistroMedicacao
Registra a administração de medicamentos pelo usuário.

**Atributos:**
- id: Identificador único do registro
- idUsuario: Referência ao usuário
- idMedicamento: Referência ao medicamento
- dosagem: Quantidade da dose
- unidade: Unidade de medida
- frequencia: Frequência de administração
- horaPrevista: Horário previsto para tomar
- horaTomada: Horário em que foi tomado
- dataInicio: Data de início do tratamento
- dataFim: Data de término do tratamento
- observacoes: Observações adicionais

**Métodos:**
- registrar(): Cria um novo registro
- confirmarTomada(): Confirma que o medicamento foi tomado
- calcularAderencia(): Calcula taxa de aderência ao tratamento

### Rotina
Define rotinas estabelecidas pelo usuário.

**Atributos:**
- id: Identificador único da rotina
- idUsuario: Referência ao usuário
- nome: Nome da rotina
- descricao: Descrição detalhada
- horario: Horário para execução
- diasSemana: Dias da semana em que a rotina deve ser executada
- prioridade: Nível de prioridade
- ativo: Indica se a rotina está ativa

**Métodos:**
- criar(): Cria uma nova rotina
- programarLembrete(): Configura lembretes
- desativar(): Desativa temporariamente a rotina

### RegistroRotina
Registra a execução de rotinas.

**Atributos:**
- id: Identificador único do registro
- idRotina: Referência à rotina
- dataHora: Data e hora da execução
- concluido: Indica se a rotina foi concluída
- observacoes: Observações adicionais

**Métodos:**
- registrar(): Cria um novo registro
- marcarConcluida(): Marca a rotina como concluída

### Gatilho
Armazena informações sobre gatilhos identificados pelo usuário.

**Atributos:**
- id: Identificador único do gatilho
- idUsuario: Referência ao usuário
- descricao: Descrição do gatilho
- categoria: Categoria do gatilho
- nivelImpacto: Nível de impacto
- estrategiasEnfrentamento: Estratégias para lidar com o gatilho
- dataIdentificacao: Data em que o gatilho foi identificado

**Métodos:**
- registrar(): Cria um novo registro de gatilho
- atualizarEstrategias(): Atualiza estratégias de enfrentamento

### OcorrenciaGatilho
Registra ocorrências de gatilhos.

**Atributos:**
- id: Identificador único da ocorrência
- idGatilho: Referência ao gatilho
- dataHora: Data e hora da ocorrência
- intensidade: Intensidade da reação
- duracao: Duração em minutos
- observacoes: Observações adicionais

**Métodos:**
- registrar(): Cria um novo registro
- analisarPadrao(): Analisa padrões de ocorrência

### Relatorio
Armazena relatórios gerados pelo sistema.

**Atributos:**
- id: Identificador único do relatório
- idUsuario: Referência ao usuário
- tipoRelatorio: Tipo de relatório
- dataInicio: Data inicial do período analisado
- dataFim: Data final do período analisado
- dataGeracao: Data de geração do relatório
- formato: Formato do relatório
- compartilhadoCom: ID do profissional com quem foi compartilhado
- observacoes: Observações adicionais

**Métodos:**
- gerar(): Gera um novo relatório
- compartilhar(): Compartilha com profissional
- exportar(): Exporta em formato específico

### ConfiguracaoNotificacao
Armazena configurações de notificações do usuário.

**Atributos:**
- id: Identificador único da configuração
- idUsuario: Referência ao usuário
- tipoNotificacao: Tipo de notificação
- ativo: Indica se a notificação está ativa
- horarioInicio: Horário inicial para notificações
- horarioFim: Horário final para notificações
- frequencia: Frequência das notificações
- som: Indica se deve emitir som
- vibracao: Indica se deve vibrar

**Métodos:**
- configurar(): Define configurações
- ativar(): Ativa notificações
- desativar(): Desativa notificações

### Meta
Armazena metas estabelecidas pelo usuário.

**Atributos:**
- id: Identificador único da meta
- idUsuario: Referência ao usuário
- descricao: Descrição da meta
- categoria: Categoria da meta
- dataInicio: Data de início
- dataFim: Data de término previsto
- status: Status atual da meta
- progresso: Percentual de progresso
- prioridade: Nível de prioridade
- observacoes: Observações adicionais

**Métodos:**
- criar(): Cria uma nova meta
- atualizarProgresso(): Atualiza o progresso
- concluir(): Marca como concluída

### ConfiguracaoApp
Armazena configurações de interface do aplicativo.

**Atributos:**
- id: Identificador único da configuração
- idUsuario: Referência ao usuário
- tema: Tema da interface
- tamanhoFonte: Tamanho da fonte
- contraste: Indica se deve usar alto contraste
- modoFoco: Indica se o modo foco está ativo
- backupAutomatico: Indica se o backup automático está ativo
- frequenciaBackup: Frequência dos backups

**Métodos:**
- configurar(): Define configurações
- aplicarTema(): Aplica o tema selecionado
- ajustarAcessibilidade(): Ajusta configurações de acessibilidade

## Relacionamentos

1. **Usuario - PerfilNeurodivergente**: Composição (1:1)
   - Um usuário possui exatamente um perfil neurodivergente

2. **Usuario - RelacionamentoProfissional - ProfissionalSaude**: Associação (N:M)
   - Um usuário pode ter relacionamentos com vários profissionais
   - Um profissional pode atender vários usuários

3. **Usuario - RegistroHumor**: Composição (1:N)
   - Um usuário pode ter vários registros de humor

4. **Usuario - RegistroSono**: Composição (1:N)
   - Um usuário pode ter vários registros de sono

5. **Usuario - AtividadeFisica**: Composição (1:N)
   - Um usuário pode ter vários registros de atividade física

6. **Usuario - TempoTela**: Composição (1:N)
   - Um usuário pode ter vários registros de tempo de tela

7. **Usuario - RegistroMedicacao - Medicamento**: Associação (N:M)
   - Um usuário pode tomar vários medicamentos
   - Um medicamento pode ser tomado por vários usuários

8. **Usuario - Rotina**: Composição (1:N)
   - Um usuário pode ter várias rotinas

9. **Rotina - RegistroRotina**: Composição (1:N)
   - Uma rotina pode ter vários registros de execução

10. **Usuario - Gatilho**: Composição (1:N)
    - Um usuário pode identificar vários gatilhos

11. **Gatilho - OcorrenciaGatilho**: Composição (1:N)
    - Um gatilho pode ter várias ocorrências

12. **Usuario - Relatorio**: Composição (1:N)
    - Um usuário pode gerar vários relatórios

13. **ProfissionalSaude - Relatorio**: Associação (1:N)
    - Um profissional pode receber vários relatórios

14. **Usuario - ConfiguracaoNotificacao**: Composição (1:N)
    - Um usuário pode ter várias configurações de notificação

15. **Usuario - Meta**: Composição (1:N)
    - Um usuário pode estabelecer várias metas

16. **Usuario - ConfiguracaoApp**: Composição (1:1)
    - Um usuário possui exatamente uma configuração de aplicativo

Este diagrama de classes representa a estrutura completa do aplicativo Polaris, mostrando todas as classes, seus atributos, métodos e os relacionamentos entre elas. O diagrama foi projetado para suportar todas as funcionalidades necessárias para o aplicativo de monitoramento para neurodivergentes.