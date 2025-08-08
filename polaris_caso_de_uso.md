# Diagrama de Caso de Uso - Aplicativo Polaris

```
+---------------------------------------------------------------------+
|                           APLICATIVO POLARIS                        |
+---------------------------------------------------------------------+
|                                                                     |
|  +-------------------+                      +------------------+    |
|  |                   |                      |                  |    |
|  |  Usuário          |                      | Profissional     |    |
|  |  Neurodivergente  |                      | de Saúde         |    |
|  |                   |                      |                  |    |
|  +--------+----------+                      +--------+---------+    |
|           |                                          |              |
|           |                                          |              |
|           v                                          v              |
|  +--------+----------+                     +--------+---------+    |
|  | Cadastrar Perfil  |                     | Visualizar       |    |
|  +-------------------+                     | Relatórios       |    |
|                                            +------------------+    |
|  +-------------------+                                             |
|  | Registrar Humor   |                                             |
|  +-------------------+                                             |
|                                                                     |
|  +-------------------+                                             |
|  | Monitorar Sono    |                                             |
|  +-------------------+                                             |
|                                                                     |
|  +-------------------+                                             |
|  | Registrar         |                                             |
|  | Atividade Física  |                                             |
|  +-------------------+                                             |
|                                                                     |
|  +-------------------+                                             |
|  | Monitorar         |                                             |
|  | Tempo de Tela     |                                             |
|  +-------------------+                                             |
|                                                                     |
|  +-------------------+                                             |
|  | Gerenciar         |                                             |
|  | Medicamentos      |                                             |
|  +-------------------+                                             |
|                                                                     |
|  +-------------------+                                             |
|  | Configurar        |                                             |
|  | Rotinas           |                                             |
|  +-------------------+                                             |
|                                                                     |
|  +-------------------+                                             |
|  | Identificar       |                                             |
|  | Gatilhos          |                                             |
|  +-------------------+                                             |
|                                                                     |
|  +-------------------+                                             |
|  | Definir Metas     |                                             |
|  +-------------------+                                             |
|                                                                     |
|  +-------------------+                     +------------------+    |
|  | Gerar Relatórios  +-------------------->| Compartilhar     |    |
|  +-------------------+                     | com Profissional |    |
|                                            +------------------+    |
|  +-------------------+                                             |
|  | Personalizar      |                                             |
|  | Interface         |                                             |
|  +-------------------+                                             |
|                                                                     |
+---------------------------------------------------------------------+
```

## Descrição dos Casos de Uso

### Ator: Usuário Neurodivergente

1. **Cadastrar Perfil**
   - Descrição: O usuário cria uma conta no aplicativo e configura seu perfil neurodivergente, indicando diagnósticos (TEA, TDAH, TAB) e preferências.
   - Fluxo Principal:
     1. Usuário fornece informações pessoais básicas
     2. Usuário indica seus diagnósticos neurodivergentes
     3. Usuário configura preferências iniciais do aplicativo
     4. Sistema cria o perfil e salva as informações

2. **Registrar Humor**
   - Descrição: O usuário registra seu estado de humor atual, incluindo nível e fatores que possam ter influenciado.
   - Fluxo Principal:
     1. Usuário seleciona nível de humor em uma escala
     2. Usuário adiciona descrição opcional
     3. Usuário indica fatores que influenciaram o humor
     4. Sistema salva o registro com data e hora

3. **Monitorar Sono**
   - Descrição: O usuário registra informações sobre seu sono, incluindo horários e qualidade.
   - Fluxo Principal:
     1. Usuário registra horário de início e fim do sono
     2. Usuário avalia qualidade do sono
     3. Usuário indica número de interrupções
     4. Usuário adiciona observações opcionais
     5. Sistema salva o registro

4. **Registrar Atividade Física**
   - Descrição: O usuário registra atividades físicas realizadas, incluindo tipo, duração e intensidade.
   - Fluxo Principal:
     1. Usuário seleciona tipo de atividade
     2. Usuário indica duração e intensidade
     3. Sistema calcula calorias estimadas
     4. Usuário adiciona observações opcionais
     5. Sistema salva o registro

5. **Monitorar Tempo de Tela**
   - Descrição: O usuário registra ou visualiza automaticamente seu tempo de uso de dispositivos eletrônicos.
   - Fluxo Principal:
     1. Sistema coleta dados de uso do dispositivo
     2. Usuário categoriza o tipo de uso (redes sociais, trabalho, etc.)
     3. Usuário avalia o impacto percebido
     4. Sistema salva o registro

6. **Gerenciar Medicamentos**
   - Descrição: O usuário configura lembretes de medicação e registra quando os medicamentos foram tomados.
   - Fluxo Principal:
     1. Usuário cadastra medicamentos e dosagens
     2. Usuário configura horários de administração
     3. Sistema emite lembretes nos horários programados
     4. Usuário confirma quando toma a medicação
     5. Sistema registra a administração

7. **Configurar Rotinas**
   - Descrição: O usuário estabelece rotinas diárias e recebe lembretes para segui-las.
   - Fluxo Principal:
     1. Usuário cria uma nova rotina
     2. Usuário define horário e dias da semana
     3. Usuário estabelece prioridade
     4. Sistema programa lembretes
     5. Usuário marca rotinas como concluídas

8. **Identificar Gatilhos**
   - Descrição: O usuário registra situações que desencadeiam respostas negativas ou crises.
   - Fluxo Principal:
     1. Usuário descreve o gatilho
     2. Usuário categoriza o gatilho
     3. Usuário indica nível de impacto
     4. Usuário registra estratégias de enfrentamento
     5. Sistema salva o registro

9. **Definir Metas**
   - Descrição: O usuário estabelece metas pessoais relacionadas à saúde mental e bem-estar.
   - Fluxo Principal:
     1. Usuário descreve a meta
     2. Usuário define categoria e prioridade
     3. Usuário estabelece prazo
     4. Sistema monitora progresso
     5. Usuário atualiza progresso periodicamente

10. **Gerar Relatórios**
    - Descrição: O usuário gera relatórios personalizados sobre seus dados de bem-estar.
    - Fluxo Principal:
      1. Usuário seleciona tipo de relatório
      2. Usuário define período de análise
      3. Sistema processa os dados
      4. Sistema apresenta visualizações e insights
      5. Usuário pode exportar ou compartilhar o relatório

11. **Personalizar Interface**
    - Descrição: O usuário personaliza a interface do aplicativo conforme suas necessidades sensoriais e cognitivas.
    - Fluxo Principal:
      1. Usuário seleciona tema (claro/escuro)
      2. Usuário ajusta tamanho de fonte
      3. Usuário configura contraste
      4. Usuário ativa/desativa modo foco
      5. Sistema aplica as configurações

12. **Compartilhar com Profissional**
    - Descrição: O usuário compartilha relatórios e dados com profissionais de saúde autorizados.
    - Fluxo Principal:
      1. Usuário seleciona relatório para compartilhar
      2. Usuário escolhe profissional da lista de autorizados
      3. Sistema envia os dados ao profissional
      4. Profissional recebe notificação

### Ator: Profissional de Saúde

1. **Visualizar Relatórios**
   - Descrição: O profissional acessa relatórios compartilhados pelos usuários para acompanhamento clínico.
   - Fluxo Principal:
     1. Profissional faz login na plataforma
     2. Profissional visualiza lista de relatórios compartilhados
     3. Profissional seleciona relatório para análise detalhada
     4. Profissional pode exportar dados para seu sistema

## Relacionamentos e Extensões

- O caso de uso "Gerar Relatórios" estende para "Compartilhar com Profissional"
- O caso de uso "Compartilhar com Profissional" está relacionado com "Visualizar Relatórios"
- Os casos de uso "Registrar Humor", "Monitorar Sono", "Registrar Atividade Física", "Monitorar Tempo de Tela", "Gerenciar Medicamentos", "Configurar Rotinas" e "Identificar Gatilhos" fornecem dados para "Gerar Relatórios"

Este diagrama de caso de uso representa as principais funcionalidades do aplicativo Polaris, mostrando como os usuários neurodivergentes e profissionais de saúde interagem com o sistema.