# Documento de Requisitos de Software

## 1. Requisitos Funcionais (RF)

### Módulo 1: Cadastros Base e Tabelas de Domínio
* **RF01 — Padronização por Tabelas de Domínio:** O sistema deve centralizar classificações operacionais em 11 tabelas auxiliares (`CentrosCusto`, `HorariosTrabalho`, `TiposValeTransporte`, `Bancos`, `TiposVinculo`, `TiposParentesco`, `PlanoContas`, `TiposFolha`, `TiposDocumentoPagamento`, `TiposDocumentoSalarioFamilia` e `NaturezasRubrica`), impedindo o preenchimento de textos livres nos processos cadastrais e de cálculo.
* **RF02 — Cadastro de Funcionários:** O sistema deve registrar os dados cadastrais, contatos pessoais e de emergência, modalidade contratual (`TRADICIONAL` ou `INTERMITENTE`), unidade salarial (`MENSAL`, `HORISTA`, `DIARISTA`), opção individual pelo regime do FGTS (`OptanteFgts` e `DataOpcaoFgts`), horário de trabalho vinculado ao divisor mensal de horas, dados bancários/PIX e controle de contrato de experiência (data final inicial e prorrogação até o limite de 90 dias).
* **RF03 — Gestão de Dependentes e Salário-Família:** O sistema deve manter o cadastro de dependentes com identificação de parentesco, condição de invalidez, incidência para IRRF e controle documental do Salário-Família (registro de datas-limite e efetiva apresentação do cartão de vacinação anual e declaração de frequência escolar semestral).
* **RF04 — Pensões Alimentícias:** O sistema deve registrar ofícios judiciais de pensão vinculados ao funcionário, permitindo regras por percentual sobre líquido, percentual sobre bruto, valor fixo ou percentual do salário mínimo, incidência sobre férias/13º e dados bancários do beneficiário.
* **RF05 — Vale-Transporte:** O sistema deve controlar a concessão de vale-transporte por vigência, permitindo múltiplas linhas/operadoras simultâneas e aplicando o desconto legal de 6% sobre o salário base, limitado ao custo total das passagens fornecidas no período.
* **RF06 — Convocações Intermitentes:** O sistema deve registrar convocações para contratos intermitentes contendo data da convocação, período de prestação de serviço, horas trabalhadas e status (`CONVOCADO`, `ACEITA`, `RECUSADA`, `ENCERRADA`).

### Módulo 2: Tabelas Legais, Rubricas e Motor de Cálculo
* **RF07 — Vigência Temporal de Parâmetros Legais:** As tabelas de alíquotas e parâmetros (`FaixasINSS`, `FaixasIRRF`, `RedutoresIRRF` e `ParametrosLegais`) devem operar por período de vigência (`InicioVigencia` e `FimVigencia`), permitindo o processamento retroativo de competências passadas sem necessidade de alteração de código.
* **RF08 — Cadastro de Eventos (Rubricas):** Os eventos da folha devem ser classificados em Proventos (`P`), Descontos (`D`) e Bases/Informativos (`B`), com marcação independente de incidência para INSS, IRRF e FGTS, além de classificação de natureza para valores custeados pela empresa (PAT, Plano de Saúde, Plano Odontológico e Seguro de Vida).
* **RF09 — Apuração de INSS (Competência):** O motor deve calcular a contribuição previdenciária pelo Regime de Competência (`DataCompetencia`), aplicando a tabela progressiva vigente com parcela a deduzir e respeitando o teto previdenciário.
* **RF10 — Apuração de IRRF (Caixa e Lei nº 15.270/2025):** O motor deve apurar o Imposto de Renda pelo Regime de Caixa (`DataPagamento`), somando rendimentos pagos dentro do mesmo mês civil, comparando automaticamente a base por Deduções Legais versus Desconto Simplificado (aplicando a menor base) e aplicando a tabela de redutores da Lei nº 15.270/2025 para rendimentos até R$ 7.350,00.
* **RF11 — Validação de Salário-Família:** O motor deve conceder a cota de salário-família apenas quando a remuneração estiver dentro do teto vigente e os documentos obrigatórios do dependente estiverem entregues dentro do prazo estabelecido.
* **RF12 — Cálculo de Contrato Intermitente:** Ao encerrar uma convocação intermitente, o recibo deve apurar as horas trabalhadas acrescidas de Férias Proporcionais + 1/3 e 13º Salário Proporcional, somando as bases de INSS e IRRF de eventuais outras convocações do mesmo funcionário no mesmo período.

### Módulo 3: Provisões, Contabilidade e Financeiro
* **RF13 — Provisões Mensais:** O sistema deve apurar mensalmente 1/12 avos de Férias + 1/3 Constitucional e 13º Salário (acrescidas de INSS Patronal e FGTS) para funcionários elegíveis, absorvendo reajustes salariais pela diferença entre o saldo acumulado devido e o saldo anterior, desconsiderando contratos intermitentes.
* **RF14 — Integração Contábil:** O sistema deve gerar lançamentos de partidas dobradas (Débito e Crédito) rateados por Centro de Custo com base no mapeamento definido na tabela `ParametrizacaoContabil`.
* **RF15 — Integração Financeira (Contas a Pagar):** O sistema deve gerar títulos financeiros para salários líquidos, pensões alimentícias e guias de recolhimento (DARF INSS, DARF IRRF e FGTS Digital), suportando emissão individual por favorecido ou aglutinada em lote/borderô bancário, identificando o tipo de documento de pagamento (`PIX`, `TED`, `CNAB_240`, `DARF`, `GUIA_FGTS_DIGITAL`, `BOLETO`) e gerenciando o ciclo de status (`ABERTO`, `ENVIADO_BANCO`, `VENCIDO`, `PAGO`, `CANCELADO`).

---

## 2. Requisitos Não Funcionais (RNF)

* **RNF01 — Trilha de Auditoria:** Todas as tabelas de cadastro e parametrização devem armazenar `UsuarioCriacao`, `DataCriacao`, `UsuarioAlteracao` e `DataAlteracao`.
* **RNF02 — Imutabilidade de Cálculos:** Registros gravados em `HistoricoCalculos` não sofrem alteração direta. Recálculos geram novos registros e preservam o detalhamento completo das rubricas e bases em coluna nativa `JSON` (`DetalhamentoJson`).
* **RNF03 — Atomicidade Transacional:** Todas as tabelas devem utilizar a engine `InnoDB` no MySQL 8.0+, garantindo que o fechamento mensal execute dentro de transações ACID com reversão integral (`ROLLBACK`) em caso de falha.
* **RNF04 — Precisão Numérica:** Valores monetários devem utilizar `DECIMAL(18,2)` no MySQL e `decimal` no C#, proibindo o uso de tipos de ponto flutuante (`FLOAT`/`DOUBLE`).
* **RNF05 — Separação de Scripts DDL:** A estrutura do banco de dados deve separar a criação das tabelas base, chaves primárias e travas de domínio (`01_create_tables.sql`) da criação das restrições de chaves estrangeiras (`02_create_foreign_keys.sql`), facilitando a implantação e manutenção do schema.
