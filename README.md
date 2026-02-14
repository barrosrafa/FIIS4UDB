# FIIS4UDB - Banco de Dados de Fundos Imobiliários

Este projeto consiste na criação e estruturação de um banco de dados MySQL para gerenciar informações de Fundos Imobiliários (FIIs), utilizando dados extraídos de uma planilha Excel.

## 🚀 Funcionalidades e Diretrizes
- **Normalização 3FN**: Estrutura otimizada para reduzir redundância.
- **MySQL**: Scripts compatíveis com MySQL 8.0+.
- **Cultura PT-BR**: Configurações de localidade e idioma em português do Brasil.
- **Inserção Eficiente**: Uso de `VALUES multi-row` para otimizar o carregamento de dados.
- **Consultas Avançadas**: Exemplos de uso de `EXISTS`, `JOINs` e agregações.

## 📁 Estrutura do Projeto
- `create_database.sql`: Script de criação do esquema (DDL).
- `insert_data.sql`: Script de povoamento das tabelas (DML).
- `queries.sql`: Exemplos de consultas SQL.
- `database_model.md`: Documentação técnica da modelagem.
- `generate_inserts.py`: Script Python utilizado para processar o Excel.

## 🛠️ Como usar
1. Execute o script `create_database.sql` no seu servidor MySQL.
2. Execute o script `insert_data.sql` para carregar os dados.
3. Utilize o arquivo `queries.sql` para testar as consultas.

---
Projeto desenvolvido conforme especificações técnicas de modelagem relacional e orientação a objetos.
