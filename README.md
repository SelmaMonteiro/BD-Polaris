# Projeto Polaris - Aplicativo de Monitoramento para Neurodivergentes

## Desenvolvido por
- Yasmin Gonçalves (yasmin.goncalves46@etec.sp.gov.br)
- Clara Nogueira (clara.moura6@etec.sp.gov.br)
- Enzo Matos (enzo.matos@etec.sp.gov.br)
- Gabryel Anjos (gabryel.anjos@etec.sp.gov.br)
- Selma Monteiro (selma.monteiro@etec.sp.gov.br)

**Instituição:** ETEC Zona Leste - Centro Estadual de Educação Tecnológica Paula Souza  
**Curso:** Técnico em Desenvolvimento de Sistemas  
**Ano:** 2025

## Visão Geral

O Polaris é um aplicativo projetado para auxiliar pessoas neurodivergentes, incluindo aquelas com transtorno afetivo bipolar (TAB), transtorno do déficit de atenção e hiperatividade (TDAH) e transtorno do espectro autista (TEA), no monitoramento de seu bem-estar. O aplicativo coleta e organiza dados de rotina, como padrões de sono, tempo de tela e nível de atividade física, permitindo que o usuário acompanhe seu comportamento ao longo do tempo.

O objetivo principal é oferecer uma interface acessível e intuitiva que auxilie os usuários a identificarem padrões e tomarem decisões mais informadas sobre sua rotina e saúde mental. Como diferencial, o Polaris permite a exportação de relatórios personalizados, facilitando o compartilhamento de informações com profissionais de saúde.

## Estrutura do Projeto

Este repositório contém a estrutura completa do banco de dados MySQL para o aplicativo Polaris, incluindo:

1. **Script SQL Completo** (`polaris_database.sql`)
   - Criação do banco de dados e tabelas
   - Índices para otimização
   - Dados de exemplo para testes
   - Views para consultas comuns
   - Stored Procedures para operações complexas
   - Triggers para automação
   - Eventos para tarefas agendadas
   - Funções para cálculos frequentes

2. **Modelo Entidade-Relacionamento** (`polaris_mer.md`)
   - Descrição detalhada de todas as entidades
   - Atributos de cada entidade
   - Relacionamentos entre entidades
   - Diagrama MER textual

3. **Diagrama de Caso de Uso** (`polaris_caso_de_uso.md`)
   - Representação visual dos casos de uso
   - Descrição detalhada de cada caso de uso
   - Fluxos principais
   - Relacionamentos e extensões

4. **Diagrama de Classes** (`polaris_diagrama_classes.md`)
   - Representação visual das classes do sistema
   - Atributos e métodos de cada classe
   - Relacionamentos entre classes
   - Descrição detalhada de cada classe

## Instalação e Configuração do Banco de Dados

### Pré-requisitos
- MySQL Server 8.0 ou superior
- MySQL Workbench (recomendado para administração)

### Passos para Instalação

1. **Instalar o MySQL Server**
   - Baixe e instale o MySQL Server da [página oficial](https://dev.mysql.com/downloads/mysql/)
   - Siga as instruções de instalação para seu sistema operacional

2. **Configurar o MySQL**
   - Defina uma senha segura para o usuário root
   - Anote as credenciais para uso posterior

3. **Importar o Banco de Dados**
   - Abra o MySQL Workbench ou outro cliente MySQL
   - Conecte-se ao servidor MySQL usando suas credenciais
   - Selecione "File" > "Open SQL Script" e navegue até o arquivo `polaris_database.sql`
   - Execute o script completo para criar o banco de dados

4. **Verificar a Instalação**
   - Execute o comando `SHOW DATABASES;` para confirmar que o banco de dados `Polaris` foi criado
   - Execute o comando `USE Polaris; SHOW TABLES;` para verificar se todas as tabelas foram criadas corretamente

## Estrutura do Banco de Dados

### Principais Tabelas

1. **Usuarios**
   - Armazena informações dos usuários do aplicativo

2. **Perfis_Neurodivergencia**
   - Armazena informações específicas sobre a neurodivergência de cada usuário

3. **Profissionais_Saude**
   - Armazena informações sobre profissionais de saúde

4. **Registros_Humor**
   - Armazena registros de humor dos usuários

5. **Registros_Sono**
   - Armazena informações sobre o sono dos usuários

6. **Atividades_Fisicas**
   - Armazena registros de atividades físicas

7. **Tempo_Tela**
   - Armazena informações sobre o tempo de uso de dispositivos

8. **Medicamentos** e **Registros_Medicacao**
   - Armazenam informações sobre medicamentos e seu uso

9. **Rotinas** e **Registros_Rotina**
   - Armazenam informações sobre rotinas estabelecidas e seu cumprimento

10. **Gatilhos** e **Ocorrencias_Gatilho**
    - Armazenam informações sobre gatilhos identificados e suas ocorrências

11. **Metas**
    - Armazena metas estabelecidas pelos usuários

12. **Relatorios**
    - Armazena relatórios gerados pelo sistema

13. **Configuracoes_App** e **Configuracoes_Notificacao**
    - Armazenam configurações personalizadas do aplicativo

### Views

O banco de dados inclui várias views para facilitar consultas comuns:

- **vw_resumo_humor_diario**: Resumo diário de humor por usuário
- **vw_resumo_sono_semanal**: Resumo semanal de sono por usuário
- **vw_aderencia_medicacao**: Taxa de aderência à medicação
- **vw_correlacao_humor_sono**: Correlação entre humor e sono
- **vw_progresso_metas**: Progresso das metas estabelecidas

### Stored Procedures

Procedures para operações complexas:

- **sp_relatorio_humor**: Gera relatório de humor por período
- **sp_aderencia_rotina**: Verifica aderência às rotinas
- **sp_analise_gatilhos**: Identifica padrões de gatilhos
- **sp_recomendacoes_rotina**: Recomenda ajustes de rotina baseados em padrões

### Funções

Funções para cálculos comuns:

- **fn_media_humor**: Calcula média de humor por período
- **fn_media_sono**: Calcula tempo médio de sono
- **fn_aderencia_medicacao**: Calcula taxa de aderência à medicação

## Uso do Banco de Dados

### Exemplos de Consultas

1. **Obter resumo de humor de um usuário específico**
   ```sql
   SELECT * FROM vw_resumo_humor_diario WHERE nome = 'Maria Silva';
   ```

2. **Verificar aderência à medicação**
   ```sql
   SELECT * FROM vw_aderencia_medicacao WHERE nome = 'João Santos';
   ```

3. **Gerar relatório de humor para um período específico**
   ```sql
   CALL sp_relatorio_humor(1, '2023-06-01', '2023-06-30');
   ```

4. **Analisar padrões de gatilhos nos últimos 30 dias**
   ```sql
   CALL sp_analise_gatilhos(2, 30);
   ```

5. **Obter recomendações de rotina baseadas em padrões**
   ```sql
   CALL sp_recomendacoes_rotina(3);
   ```

## Contribuição

Para contribuir com o projeto Polaris:

1. Faça um fork do repositório
2. Crie uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Faça commit das suas alterações (`git commit -m 'Adiciona nova feature'`)
4. Faça push para a branch (`git push origin feature/nova-feature`)
5. Abra um Pull Request

## Referências

- Faurholt-Jepsen, M., Frost, M., Vinberg, M., Christensen, E. M., Bardram, J. E., & Kessing, L. V. (2015). Daily electronic self-monitoring in bipolar disorder using smartphones–the MONARCA I trial: A randomized, placebo-controlled, single-blind, parallel group trial. Psychological Medicine, 45(13), 2691-2704.

- Migliorini, R., & Teti, A. (2019). Tecnologia e saúde mental: O uso de aplicativos móveis no tratamento do transtorno bipolar. Revista de Psicologia da UNESP, 18(1), 45-58.

- Nicholas, J., Larsen, M. E., Proudfoot, J., & Christensen, H. (2015). Mobile apps for bipolar disorder: A systematic review of features and content quality. Journal of Medical Internet Research, 17(8), e198.

- Ortega, F. (2009). O sujeito cerebral e o movimento da neurodiversidade.

## Licença

Este projeto está licenciado sob a licença MIT - veja o arquivo LICENSE para detalhes.

---

© 2025 Equipe Polaris - ETEC Zona Leste