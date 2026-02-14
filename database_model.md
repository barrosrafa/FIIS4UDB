# Modelo de Banco de Dados - FIIS4UDB

Este documento descreve a modelagem do banco de dados para Fundos Imobiliários (FIIs), aplicando a **Terceira Forma Normal (3FN)** e princípios de **Orientação a Objetos**.

## 1. Princípios de Modelagem
- **Nomes de Tabelas no Plural**: Seguindo as diretrizes do projeto.
- **Normalização (3FN)**: Eliminação de redundâncias e dependências transitivas.
- **Influência OO**: Entidades tratadas como classes com atributos específicos, utilizando chaves estrangeiras para relacionamentos.
- **Flags**: Uso de `TINYINT(1)` para representar booleanos.

## 2. Estrutura das Tabelas

### Tabela: `Setores`
Armazena as categorias de setores dos fundos para evitar repetição de strings.
- `id`: INT (PK, AUTO_INCREMENT)
- `nome`: VARCHAR(100) (NOT NULL, UNIQUE)

### Tabela: `Administradores` (Opcional/Futuro)
*Nota: Como os dados de administradores não estão explícitos como uma coluna separada de nomes no Excel (apenas taxas), manteremos as taxas vinculadas ao fundo, mas poderíamos normalizar se tivéssemos os nomes dos administradores.*

### Tabela: `Fundos`
Dados principais e de identificação do fundo.
- `id`: INT (PK, AUTO_INCREMENT)
- `ticker`: CHAR(6) (NOT NULL, UNIQUE) - Ex: 'ALZR11'
- `setor_id`: INT (FK para `Setores.id`)
- `quantidade_ativos`: INT (DEFAULT 0)
- `num_cotistas`: INT (DEFAULT 0)

### Tabela: `IndicadoresFinanceiros`
Dados que variam com o tempo (Preço, P/VP, etc).
- `id`: INT (PK, AUTO_INCREMENT)
- `fundo_id`: INT (FK para `Fundos.id`)
- `preco_atual`: DECIMAL(15,2)
- `liquidez_diaria`: DECIMAL(15,2)
- `p_vp`: DECIMAL(5,2)
- `vpa`: DECIMAL(15,2)
- `patrimonio_liquido`: DECIMAL(20,2)
- `volatilidade`: DECIMAL(10,2)

### Tabela: `Dividendos`
Informações sobre proventos.
- `id`: INT (PK, AUTO_INCREMENT)
- `fundo_id`: INT (FK para `Fundos.id`)
- `ultimo_dividendo`: DECIMAL(15,2)
- `dividend_yield`: DECIMAL(5,2)
- `dy_ano`: DECIMAL(5,2)
- `dy_12m_media`: DECIMAL(5,2)

### Tabela: `Rentabilidades`
Dados de performance.
- `id`: INT (PK, AUTO_INCREMENT)
- `fundo_id`: INT (FK para `Fundos.id`)
- `variacao_preco`: DECIMAL(5,2)
- `rentabilidade_periodo`: DECIMAL(5,2)
- `rentabilidade_acumulada`: DECIMAL(5,2)

### Tabela: `Taxas`
Configurações de custos do fundo.
- `id`: INT (PK, AUTO_INCREMENT)
- `fundo_id`: INT (FK para `Fundos.id`)
- `taxa_gestao`: VARCHAR(100)
- `taxa_performance`: VARCHAR(100)
- `taxa_administracao`: VARCHAR(100)

## 3. Normalização 3FN Aplicada
1. **1FN**: Todos os atributos são atômicos.
2. **2FN**: Todos os atributos não-chave dependem totalmente da chave primária.
3. **3FN**: Não existem dependências transitivas (ex: Setor foi movido para uma tabela própria para evitar que o nome do setor dependa do Ticker, que por sua vez depende do ID).
