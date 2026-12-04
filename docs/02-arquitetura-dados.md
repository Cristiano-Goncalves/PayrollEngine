# Arquitetura de Dados e Modelo Entidade-Relacionamento (DER)

O banco de dados relacional foi projetado para **MySQL 8.0+** utilizando a engine **InnoDB** e codificação **utf8mb4**, composto por **28 tabelas** normalizadas até a 3ª Forma Normal (3FN) e divididas em quatro domínios lógicos. Todas as tabelas cadastrais contam com colunas padrão de auditoria (`UsuarioCriacao`, `DataCriacao`, `UsuarioAlteracao`, `DataAlteracao`).

## 1. Convenções de Tipos de Dados (MySQL)

* **Chaves Primárias:** `INT AUTO_INCREMENT PRIMARY KEY`
* **Valores Monetários:** `DECIMAL(18,2)`
* **Alíquotas e Fatores:** `DECIMAL(10,6)` / `DECIMAL(5,2)`
* **Indicadores Lógicos:** `BOOLEAN` (`TINYINT(1)`)
* **Datas e Auditoria:** `DATE` e `DATETIME`
* **Memória de Cálculo:** `JSON` (validação nativa no MySQL 8.0+)

## 2. Inventário de Tabelas

### Domínio 1: Tabelas de Domínio / Tipo (11 Tabelas)
1. `CentrosCusto`: Estrutura de rateio departamental e contábil.
2. `HorariosTrabalho`: Escalas de trabalho, carga semanal e divisor mensal de horas.
3. `TiposValeTransporte`: Operadoras, linhas e tarifas unitárias vigentes.
4. `Bancos`: Códigos Febraban e instituições financeiras.
5. `TiposVinculo`: Categorias contratuais, código eSocial, alíquota padrão de FGTS e flag de geração de provisão.
6. `TiposParentesco`: Graus de parentesco e regras padrão de elegibilidade.
7. `PlanoContas`: Contas contábeis analíticas para débito e crédito.
8. `TiposFolha`: Tipos de processamento (`MENSAL`, `ADIANTAMENTO`, `FERIAS`, `13_SALARIO`, `RESCISAO`, `INTERMITENTE`).
9. `TiposDocumentoPagamento`: Formas e instrumentos de liquidação financeira (`PIX`, `TED`, `CNAB_240`, `DARF`, `GUIA_FGTS_DIGITAL`, `BOLETO`).
10. `TiposDocumentoSalarioFamilia`: Documentos comprobatórios exigidos e periodicidade de entrega.
11. `NaturezasRubrica`: Classificação fiscal/patronal dos eventos (bases de cálculo e benefícios custeados pela empresa).

### Domínio 2: Pessoal e Contratos (6 Tabelas)
12. `Funcionarios`: Cadastro mestre, vínculo, experiência, horário, opção FGTS e dados bancários.
13. `Dependentes`: Dependentes vinculados ao funcionário.
14. `DependentesDocumentosSalarioFamilia`: Controle de vencimento e entrega de vacinas e frequência escolar.
15. `PensoesAlimenticias`: Regras de desconto judicial e dados bancários dos beneficiários.
16. `FuncionariosValeTransporte`: Vínculo de utilização e quantidade diária de passagens por funcionário.
17. `ConvocacoesIntermitentes`: Histórico e controle de períodos convocados para contratos intermitentes.

### Domínio 3: Tabelas Legais, Motor de Folha e Provisões (7 Tabelas)
18. `Eventos`: Rubricas de provento (`P`), desconto (`D`) e base/informativo (`B`).
19. `FaixasINSS`: Tabela progressiva previdenciária por vigência.
20. `FaixasIRRF`: Tabela progressiva de Imposto de Renda por vigência.
21. `RedutoresIRRF`: Faixas de isenção e redução gradual da Lei nº 15.270/2025 por vigência.
22. `ParametrosLegais`: Valores fixos legais por vigência (dedução por dependente, desconto simplificado, cotas e tetos de salário-família).
23. `HistoricoCalculos`: Registro imutável dos holerites e recibos processados.
24. `ProvisoesMensais`: Controle mensal de avos, saldos e encargos de Férias e 13º Salário.

### Domínio 4: Back-Office Contábil e Financeiro (4 Tabelas)
25. `ParametrizacaoContabil`: Mapeamento de contas débito/crédito por evento e centro de custo.
26. `LancamentosContabeis`: Lotes contábeis gerados para integração.
27. `TitulosFinanceiros`: Contas a pagar de salários, pensões e guias tributárias.
28. `TitulosFinanceirosItens`: Detalhamento individual por funcionário quando o título financeiro é gerado em lote aglutinado.

---

## 3. Diagrama Entidade-Relacionamento (DER)

```mermaid
erDiagram
    %% TABELAS DE DOMÍNIO
    CentrosCusto ||--o{ Funcionarios : "aloca"
    CentrosCusto |o--o{ ParametrizacaoContabil : "rateia"
    CentrosCusto ||--o{ LancamentosContabeis : "apropria"
    HorariosTrabalho |o--o{ Funcionarios : "define jornada"
    TiposValeTransporte ||--o{ FuncionariosValeTransporte : "define tarifa"
    Bancos |o--o{ Funcionarios : "conta salario"
    Bancos |o--o{ PensoesAlimenticias : "conta pensao"
    Bancos |o--o{ TitulosFinanceirosItens : "conta lote"
    TiposVinculo ||--o{ Funcionarios : "enquadra"
    TiposParentesco ||--o{ Dependentes : "classifica"
    TiposDocumentoSalarioFamilia ||--o{ DependentesDocumentosSalarioFamilia : "tipifica"
    NaturezasRubrica |o--o{ Eventos : "classifica natureza"
    TiposFolha ||--o{ HistoricoCalculos : "define processamento"
    TiposDocumentoPagamento ||--o{ TitulosFinanceiros : "define meio pagamento"
    PlanoContas ||--o{ ParametrizacaoContabil : "conta debito/credito"
    PlanoContas ||--o{ LancamentosContabeis : "movimenta conta"

    %% PESSOAL E CONTRATOS
    Funcionarios ||--o{ Dependentes : "possui"
    Dependentes ||--o{ DependentesDocumentosSalarioFamilia : "comprova"
    Funcionarios ||--o{ PensoesAlimenticias : "paga pensao"
    Dependentes |o--o{ PensoesAlimenticias : "alimentando"
    Funcionarios ||--o{ FuncionariosValeTransporte : "utiliza"
    Funcionarios ||--o{ ConvocacoesIntermitentes : "convocado"

    %% MOTOR E PROVISÕES
    Funcionarios ||--o{ HistoricoCalculos : "processa"
    ConvocacoesIntermitentes |o--o{ HistoricoCalculos : "origina recibo"
    Funcionarios ||--o{ ProvisoesMensais : "provisiona"

    %% BACK-OFFICE
    Eventos ||--o{ ParametrizacaoContabil : "parametriza"
    Funcionarios |o--o{ TitulosFinanceiros : "titulo individual"
    TitulosFinanceiros ||--o{ TitulosFinanceirosItens : "detalha lote"
    Funcionarios ||--o{ TitulosFinanceirosItens : "compoe lote"
