# DIAGRAMA DE CASO DE USO - POLARIS

## Aplicativo de Monitoramento de Bem-Estar

### Descrição do Sistema
Nesse modelo, o único ator identificado é o usuário, que é o responsável por todas as ações dentro do sistema.

As funcionalidades mapeadas incluem o registro de humor e hábitos, a visualização de dados integrados de dispositivos vestíveis, a recepção de alertas personalizados, além de geração e exportação de relatórios com informações relevantes para seu autocuidado e possível acompanhamento profissional.

### Atores
- **Usuário**: Ator principal que interage com todas as funcionalidades do sistema

### Casos de Uso

#### 1. Registrar humor e hábitos
- **Ator**: Usuário
- **Descrição**: Permite ao usuário registrar seu estado emocional e hábitos diários
- **Fluxo Principal**:
  1. Usuário acessa a funcionalidade de registro
  2. Sistema apresenta formulário para entrada de dados
  3. Usuário insere informações sobre humor e hábitos
  4. Sistema armazena os dados registrados

#### 2. Monitorar
- **Ator**: Usuário
- **Descrição**: Permite visualização e acompanhamento dos dados coletados
- **Fluxo Principal**:
  1. Usuário acessa a área de monitoramento
  2. Sistema exibe dados integrados de dispositivos vestíveis
  3. Usuário visualiza informações consolidadas

#### 3. Emitir alertas
- **Ator**: Usuário
- **Descrição**: Sistema gera alertas personalizados baseados nos dados coletados
- **Fluxo Principal**:
  1. Sistema analisa dados coletados
  2. Sistema identifica padrões que requerem atenção
  3. Sistema emite alertas personalizados para o usuário

#### 4. Analisar dados
- **Ator**: Usuário
- **Descrição**: Permite análise detalhada dos dados coletados
- **Fluxo Principal**:
  1. Usuário acessa funcionalidade de análise
  2. Sistema processa dados históricos
  3. Sistema apresenta análises e insights
  4. Usuário visualiza tendências e padrões

#### 5. Exportar relatórios
- **Ator**: Usuário
- **Descrição**: Gera e exporta relatórios com informações relevantes
- **Fluxo Principal**:
  1. Usuário solicita geração de relatório
  2. Sistema compila dados relevantes
  3. Sistema gera relatório formatado
  4. Usuário exporta relatório para acompanhamento profissional

### Relacionamentos
- Todos os casos de uso são iniciados pelo **Usuário**
- O sistema integra dados de dispositivos vestíveis para enriquecer as funcionalidades
- Os relatórios gerados podem ser utilizados para autocuidado e acompanhamento profissional

### Benefícios do Sistema
- Monitoramento contínuo do bem-estar
- Alertas proativos para cuidados preventivos
- Dados estruturados para acompanhamento profissional
- Interface integrada com dispositivos vestíveis
- Relatórios personalizados para diferentes necessidades