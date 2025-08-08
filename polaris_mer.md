# Modelo Entidade-Relacionamento (MER) - Banco de Dados Polaris

## Entidades e Atributos

### Usuários
- **id_usuario** (PK)
- nome
- email
- senha
- data_nascimento
- genero
- data_cadastro
- ultimo_acesso
- ativo

### Perfis_Neurodivergencia
- **id_perfil** (PK)
- id_usuario (FK)
- tem_tea
- tem_tdah
- tem_tab
- outros_diagnosticos
- data_atualizacao

### Profissionais_Saude
- **id_profissional** (PK)
- nome
- especialidade
- email
- telefone
- codigo_registro

### Usuario_Profissional
- **id_usuario** (PK, FK)
- **id_profissional** (PK, FK)
- data_inicio
- data_fim
- permissao_compartilhar

### Registros_Humor
- **id_registro** (PK)
- id_usuario (FK)
- nivel_humor
- descricao
- data_hora
- fatores_influencia

### Registros_Sono
- **id_sono** (PK)
- id_usuario (FK)
- hora_inicio
- hora_fim
- qualidade_sono
- interrupcoes
- observacoes

### Atividades_Fisicas
- **id_atividade** (PK)
- id_usuario (FK)
- tipo_atividade
- duracao
- intensidade
- data_hora
- calorias_estimadas
- observacoes

### Tempo_Tela
- **id_tempo_tela** (PK)
- id_usuario (FK)
- data
- tempo_total
- categoria_app
- impacto_percebido

### Medicamentos
- **id_medicamento** (PK)
- nome
- principio_ativo
- categoria

### Registros_Medicacao
- **id_registro_med** (PK)
- id_usuario (FK)
- id_medicamento (FK)
- dosagem
- unidade
- frequencia
- hora_prevista
- hora_tomada
- data_inicio
- data_fim
- observacoes

### Rotinas
- **id_rotina** (PK)
- id_usuario (FK)
- nome
- descricao
- horario
- dias_semana
- prioridade
- ativo

### Registros_Rotina
- **id_registro_rotina** (PK)
- id_rotina (FK)
- data_hora
- concluido
- observacoes

### Gatilhos
- **id_gatilho** (PK)
- id_usuario (FK)
- descricao
- categoria
- nivel_impacto
- estrategias_enfrentamento
- data_identificacao

### Ocorrencias_Gatilho
- **id_ocorrencia** (PK)
- id_gatilho (FK)
- data_hora
- intensidade
- duracao
- observacoes

### Relatorios
- **id_relatorio** (PK)
- id_usuario (FK)
- tipo_relatorio
- data_inicio
- data_fim
- data_geracao
- formato
- compartilhado_com (FK)
- observacoes

### Configuracoes_Notificacao
- **id_config** (PK)
- id_usuario (FK)
- tipo_notificacao
- ativo
- horario_inicio
- horario_fim
- frequencia
- som
- vibracao

### Metas
- **id_meta** (PK)
- id_usuario (FK)
- descricao
- categoria
- data_inicio
- data_fim
- status
- progresso
- prioridade
- observacoes

### Configuracoes_App
- **id_config_app** (PK)
- id_usuario (FK)
- tema
- tamanho_fonte
- contraste
- modo_foco
- backup_automatico
- frequencia_backup

## Relacionamentos

1. **Usuário possui Perfil de Neurodivergência** (1:1)
   - Um usuário possui um perfil de neurodivergência
   - Um perfil de neurodivergência pertence a um usuário

2. **Usuário consulta Profissional de Saúde** (N:M)
   - Um usuário pode consultar vários profissionais de saúde
   - Um profissional de saúde pode atender vários usuários
   - Relacionamento implementado pela tabela Usuario_Profissional

3. **Usuário registra Humor** (1:N)
   - Um usuário pode ter vários registros de humor
   - Um registro de humor pertence a um usuário

4. **Usuário registra Sono** (1:N)
   - Um usuário pode ter vários registros de sono
   - Um registro de sono pertence a um usuário

5. **Usuário realiza Atividade Física** (1:N)
   - Um usuário pode realizar várias atividades físicas
   - Uma atividade física é realizada por um usuário

6. **Usuário registra Tempo de Tela** (1:N)
   - Um usuário pode ter vários registros de tempo de tela
   - Um registro de tempo de tela pertence a um usuário

7. **Usuário toma Medicamento** (N:M)
   - Um usuário pode tomar vários medicamentos
   - Um medicamento pode ser tomado por vários usuários
   - Relacionamento implementado pela tabela Registros_Medicacao

8. **Usuário estabelece Rotina** (1:N)
   - Um usuário pode estabelecer várias rotinas
   - Uma rotina pertence a um usuário

9. **Rotina possui Registros** (1:N)
   - Uma rotina pode ter vários registros de execução
   - Um registro de rotina pertence a uma rotina

10. **Usuário identifica Gatilho** (1:N)
    - Um usuário pode identificar vários gatilhos
    - Um gatilho é identificado por um usuário

11. **Gatilho possui Ocorrências** (1:N)
    - Um gatilho pode ter várias ocorrências
    - Uma ocorrência pertence a um gatilho

12. **Usuário gera Relatório** (1:N)
    - Um usuário pode gerar vários relatórios
    - Um relatório é gerado por um usuário

13. **Profissional recebe Relatório** (1:N)
    - Um profissional pode receber vários relatórios
    - Um relatório pode ser compartilhado com um profissional

14. **Usuário configura Notificações** (1:N)
    - Um usuário pode ter várias configurações de notificação
    - Uma configuração de notificação pertence a um usuário

15. **Usuário estabelece Metas** (1:N)
    - Um usuário pode estabelecer várias metas
    - Uma meta pertence a um usuário

16. **Usuário personaliza Configurações do App** (1:1)
    - Um usuário possui uma configuração do aplicativo
    - Uma configuração do aplicativo pertence a um usuário

## Diagrama MER

```
[Usuários] 1──1 [Perfis_Neurodivergencia]
    │
    │1
    ├───N [Registros_Humor]
    │
    │1
    ├───N [Registros_Sono]
    │
    │1
    ├───N [Atividades_Fisicas]
    │
    │1
    ├───N [Tempo_Tela]
    │
    │1
    ├───N [Rotinas]───1───N [Registros_Rotina]
    │
    │1
    ├───N [Gatilhos]───1───N [Ocorrencias_Gatilho]
    │
    │1
    ├───N [Metas]
    │
    │1
    ├───N [Configuracoes_Notificacao]
    │
    │1
    ├───1 [Configuracoes_App]
    │
    │N
    └───M [Profissionais_Saude]
         │
         │1
         └───N [Relatorios]───N───1 [Usuários]

[Medicamentos]───N───M [Usuários] (via Registros_Medicacao)
```

Este modelo representa a estrutura completa do banco de dados Polaris, mostrando todas as entidades, seus atributos e os relacionamentos entre elas. O banco de dados foi projetado para suportar todas as funcionalidades necessárias para o aplicativo de monitoramento para neurodivergentes.