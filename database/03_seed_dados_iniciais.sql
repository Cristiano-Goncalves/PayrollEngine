-- ============================================================================
-- PAYROLL ENGINE - SCRIPT 03: CARGA INICIAL (DOMÍNIOS, TABELAS LEGAIS E EXEMPLO)
-- SGBD: MySQL 8.0+ | Executar após o script 02_create_foreign_keys.sql
-- Conformidade LGPD: Dados pessoais estritamente fictícios para ambiente de teste
-- ============================================================================

USE PayrollEngine;

SET @UsuarioSeed = 'SYSTEM_SEED';

-- ============================================================================
-- 1. TABELAS DE DOMÍNIO / TIPO
-- ============================================================================

INSERT INTO CentrosCusto (Codigo, Descricao, Ativo, UsuarioCriacao) VALUES
('CC-100', 'Administrativo e Financeiro', TRUE, @UsuarioSeed),
('CC-200', 'Tecnologia e Desenvolvimento', TRUE, @UsuarioSeed),
('CC-300', 'Operacoes e Logistica', TRUE, @UsuarioSeed);

INSERT INTO HorariosTrabalho (Codigo, Descricao, CargaHorariaSemanal, JornadaMensalHoras, Ativo, UsuarioCriacao) VALUES
('HOR-220', 'Comercial 44h Semanais (Seg a Sab)', 44.00, 220.00, TRUE, @UsuarioSeed),
('HOR-200', 'Administrativo 40h Semanais (Seg a Sex)', 40.00, 200.00, TRUE, @UsuarioSeed),
('HOR-180', 'Turno 36h Semanais (6h Diarias)', 36.00, 180.00, TRUE, @UsuarioSeed),
('HOR-150', 'Estagio / Aprendiz 30h Semanais', 30.00, 150.00, TRUE, @UsuarioSeed);

INSERT INTO TiposValeTransporte (Codigo, Descricao, Operadora, ValorTarifaAtual, DataUltimaAtualizacaoTarifa, Ativo, UsuarioCriacao) VALUES
('VT-URB-01', 'Vale Transporte Urbano Municipal', 'Consorcio Transporte Urbano', 4.50, '2026-01-01', TRUE, @UsuarioSeed),
('VT-MET-02', 'Vale Transporte Metropolitano Integrado', 'Integracao Metropolitana', 7.80, '2026-01-01', TRUE, @UsuarioSeed);

INSERT INTO Bancos (CodigoFebraban, NomeBanco, Ativo, UsuarioCriacao) VALUES
('001', 'Banco do Brasil S.A.', TRUE, @UsuarioSeed),
('104', 'Caixa Economica Federal', TRUE, @UsuarioSeed),
('237', 'Banco Bradesco S.A.', TRUE, @UsuarioSeed),
('341', 'Itau Unibanco S.A.', TRUE, @UsuarioSeed),
('260', 'Nu Pagamentos S.A. (Nubank)', TRUE, @UsuarioSeed);

INSERT INTO TiposVinculo (Codigo, Descricao, CodigoCategoriaEsocial, AliquotaFgtsPadrao, GeraProvisao, Ativo, UsuarioCriacao) VALUES
('CLT-IND', 'Empregado CLT Prazo Indeterminado', '101', 8.00, TRUE, TRUE, @UsuarioSeed),
('CLT-INT', 'Empregado Contrato Intermitente', '111', 8.00, FALSE, TRUE, @UsuarioSeed),
('APRENDIZ', 'Menor / Jovem Aprendiz (Lei 10.097)', '103', 2.00, TRUE, TRUE, @UsuarioSeed),
('ESTAGIO', 'Estagiario (Lei 11.788)', '901', 0.00, FALSE, TRUE, @UsuarioSeed),
('DIRETOR', 'Diretor Nao Empregado (Estatutario)', '721', 8.00, FALSE, TRUE, @UsuarioSeed);

INSERT INTO TiposParentesco (CodigoEsocial, Descricao, PermiteSalarioFamilia, IdadeLimiteIrrf, Ativo, UsuarioCriacao) VALUES
('01', 'Conjuge ou Companheiro(a)', FALSE, NULL, TRUE, @UsuarioSeed),
('03', 'Filho(a) ou Enteado(a)', TRUE, 21, TRUE, @UsuarioSeed),
('04', 'Filho(a) ou Enteado(a) Universitario(a)', FALSE, 24, TRUE, @UsuarioSeed),
('09', 'Pais, Avos e Bisavos', FALSE, NULL, TRUE, @UsuarioSeed),
('11', 'Menor Pobre sob Guarda Judicial', TRUE, 21, TRUE, @UsuarioSeed);

INSERT INTO PlanoContas (CodigoConta, Descricao, Natureza, AceitaLancamento, Ativo, UsuarioCriacao) VALUES
('3.1.1.01.001', 'Despesa com Salarios e Ordenados', 'DEVEDORA', TRUE, TRUE, @UsuarioSeed),
('3.1.1.01.002', 'Despesa com Horas Extras e Adicionais', 'DEVEDORA', TRUE, TRUE, @UsuarioSeed),
('3.1.1.02.001', 'Despesa com FGTS', 'DEVEDORA', TRUE, TRUE, @UsuarioSeed),
('3.1.1.02.002', 'Despesa com INSS Patronal', 'DEVEDORA', TRUE, TRUE, @UsuarioSeed),
('3.1.1.03.001', 'Despesa com Provisao de Ferias + 1/3', 'DEVEDORA', TRUE, TRUE, @UsuarioSeed),
('3.1.1.03.002', 'Despesa com Provisao de 13o Salario', 'DEVEDORA', TRUE, TRUE, @UsuarioSeed),
('2.1.2.01.001', 'Salarios a Pagar', 'CREDORA', TRUE, TRUE, @UsuarioSeed),
('2.1.2.02.001', 'INSS a Recolher', 'CREDORA', TRUE, TRUE, @UsuarioSeed),
('2.1.2.02.002', 'IRRF a Recolher', 'CREDORA', TRUE, TRUE, @UsuarioSeed),
('2.1.2.02.003', 'FGTS a Recolher', 'CREDORA', TRUE, TRUE, @UsuarioSeed),
('2.1.2.03.001', 'Pensoes Alimenticias a Pagar', 'CREDORA', TRUE, TRUE, @UsuarioSeed),
('2.1.3.01.001', 'Provisao de Ferias a Pagar', 'CREDORA', TRUE, TRUE, @UsuarioSeed),
('2.1.3.01.002', 'Provisao de 13o Salario a Pagar', 'CREDORA', TRUE, TRUE, @UsuarioSeed);

INSERT INTO TiposFolha (Codigo, Descricao, TributacaoExclusivaIrrf, Ativo, UsuarioCriacao) VALUES
('MENSAL', 'Folha de Pagamento Mensal', FALSE, TRUE, @UsuarioSeed),
('ADIANTAMENTO', 'Adiantamento Quinzenal de Salario', FALSE, TRUE, @UsuarioSeed),
('FERIAS', 'Recibo de Ferias', FALSE, TRUE, @UsuarioSeed),
('13_SALARIO', 'Decimo Terceiro Salario (2a Parcela)', TRUE, TRUE, @UsuarioSeed),
('RESCISAO', 'Rescisao Contratual (TRCT)', FALSE, TRUE, @UsuarioSeed),
('INTERMITENTE', 'Recibo de Convocacao Intermitente', FALSE, TRUE, @UsuarioSeed);

INSERT INTO TiposDocumentoPagamento (Codigo, Descricao, ExigeDadosBancarios, ExigeCodigoBarras, Ativo, UsuarioCriacao) VALUES
('PIX', 'Transferencia Instantanea PIX', TRUE, FALSE, TRUE, @UsuarioSeed),
('TED', 'Transferencia Eletronica Disponivel', TRUE, FALSE, TRUE, @UsuarioSeed),
('CNAB_240', 'Arquivo Remessa Bancaria Lote CNAB 240', TRUE, FALSE, TRUE, @UsuarioSeed),
('DARF', 'Documento de Arrecadacao de Receitas Federais', FALSE, TRUE, TRUE, @UsuarioSeed),
('GUIA_FGTS_DIGITAL', 'Guia de Recolhimento FGTS Digital (GFD)', FALSE, TRUE, TRUE, @UsuarioSeed),
('BOLETO', 'Boleto de Cobranca Bancaria', FALSE, TRUE, TRUE, @UsuarioSeed);

INSERT INTO TiposDocumentoSalarioFamilia (Codigo, Descricao, IdadeMinimaAnos, IdadeMaximaAnos, PeriodicidadeMeses, Ativo, UsuarioCriacao) VALUES
('CARTAO_VACINA', 'Caderneta de Vacinacao Atualizada (Ate 6 anos)', 0, 6, 12, TRUE, @UsuarioSeed),
('DECLARACAO_ESCOLAR', 'Comprovante de Frequencia Escolar (7 a 14 anos)', 7, 14, 6, TRUE, @UsuarioSeed),
('LAUDO_INVALIDEZ', 'Laudo Pericial de Invalidez (Qualquer idade)', 0, 99, 0, TRUE, @UsuarioSeed);

INSERT INTO NaturezasRubrica (Codigo, CodigoEsocial, Descricao, Ativo, UsuarioCriacao) VALUES
('SALARIO_BASE', '1000', 'Salario Base / Vencimento Contratual', TRUE, @UsuarioSeed),
('HORA_EXTRA', '1003', 'Horas Extras e Adicionais', TRUE, @UsuarioSeed),
('FERIAS_PROP', '1020', 'Ferias Proporcionais + 1/3 (Intermitente)', TRUE, @UsuarioSeed),
('DECIMO_TERC_PROP', '5001', '13o Salario Proporcional (Intermitente)', TRUE, @UsuarioSeed),
('SALARIO_FAMILIA', '1409', 'Cota de Salario-Familia', TRUE, @UsuarioSeed),
('DESC_INSS', '9201', 'Contribuicao Previdenciaria (INSS)', TRUE, @UsuarioSeed),
('DESC_IRRF', '9203', 'Imposto de Renda Retido na Fonte (IRRF)', TRUE, @UsuarioSeed),
('DESC_VT', '9216', 'Desconto Vale-Transporte (6%)', TRUE, @UsuarioSeed),
('DESC_PENSAO', '9213', 'Pensao Alimenticia Judicial', TRUE, @UsuarioSeed),
('BASE_INSS', '9901', 'Base de Calculo INSS (Informativo)', TRUE, @UsuarioSeed),
('BASE_IRRF', '9902', 'Base de Calculo IRRF (Informativo)', TRUE, @UsuarioSeed),
('BASE_FGTS', '9903', 'Base de Calculo FGTS (Informativo)', TRUE, @UsuarioSeed),
('VALOR_FGTS', '9908', 'Deposito FGTS do Periodo (Informativo)', TRUE, @UsuarioSeed),
('PAT_EMPRESA', '1801', 'Alimentacao PAT Custeada pela Empresa', TRUE, @UsuarioSeed),
('PLANO_SAUDE_EMPRESA', '1407', 'Assistencia Medica Custeada pela Empresa', TRUE, @UsuarioSeed);

-- ============================================================================
-- 2. EVENTOS (RUBRICAS DA FOLHA)
-- ============================================================================

INSERT INTO Eventos (Codigo, Descricao, Tipo, IncideInss, IncideIrrf, IncideFgts, NaturezaRubricaId, Ativo, UsuarioCriacao) VALUES
('001', 'Salario Base Mensal', 'P', TRUE, TRUE, TRUE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'SALARIO_BASE'), TRUE, @UsuarioSeed),
('002', 'Horas Trabalhadas Intermitente', 'P', TRUE, TRUE, TRUE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'SALARIO_BASE'), TRUE, @UsuarioSeed),
('003', 'Hora Extra 50%', 'P', TRUE, TRUE, TRUE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'HORA_EXTRA'), TRUE, @UsuarioSeed),
('004', 'Ferias Proporcionais + 1/3 (Intermitente)', 'P', TRUE, TRUE, TRUE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'FERIAS_PROP'), TRUE, @UsuarioSeed),
('005', '13o Salario Proporcional (Intermitente)', 'P', TRUE, TRUE, TRUE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'DECIMO_TERC_PROP'), TRUE, @UsuarioSeed),
('006', 'Cota Salario-Familia', 'P', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'SALARIO_FAMILIA'), TRUE, @UsuarioSeed),
('101', 'Desconto INSS', 'D', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'DESC_INSS'), TRUE, @UsuarioSeed),
('102', 'Desconto IRRF', 'D', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'DESC_IRRF'), TRUE, @UsuarioSeed),
('103', 'Desconto Vale-Transporte', 'D', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'DESC_VT'), TRUE, @UsuarioSeed),
('104', 'Pensao Alimenticia Judicial', 'D', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'DESC_PENSAO'), TRUE, @UsuarioSeed),
('901', 'Base de Calculo INSS', 'B', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'BASE_INSS'), TRUE, @UsuarioSeed),
('902', 'Base de Calculo IRRF', 'B', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'BASE_IRRF'), TRUE, @UsuarioSeed),
('903', 'Base de Calculo FGTS', 'B', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'BASE_FGTS'), TRUE, @UsuarioSeed),
('904', 'FGTS Recolhido no Mes', 'B', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'VALOR_FGTS'), TRUE, @UsuarioSeed),
('905', 'Beneficio Alimentacao PAT (Empresa)', 'B', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'PAT_EMPRESA'), TRUE, @UsuarioSeed),
('906', 'Plano de Saude Empresarial (Cota Empresa)', 'B', FALSE, FALSE, FALSE, (SELECT Id FROM NaturezasRubrica WHERE Codigo = 'PLANO_SAUDE_EMPRESA'), TRUE, @UsuarioSeed);

-- ============================================================================
-- 3. TABELAS LEGAIS (INSS, IRRF, REDUTORES LEI 15.270/2025 E PARÂMETROS)
-- ============================================================================

INSERT INTO FaixasINSS (InicioVigencia, FimVigencia, FaixaOrdem, ValorMinimo, ValorMaximo, Aliquota, ParcelaDeduzir, UsuarioCriacao) VALUES
('2026-01-01', NULL, 1, 0.00, 1621.00, 7.50, 0.00, @UsuarioSeed),
('2026-01-01', NULL, 2, 1621.01, 2902.84, 9.00, 24.32, @UsuarioSeed),
('2026-01-01', NULL, 3, 2902.85, 4354.27, 12.00, 111.40, @UsuarioSeed),
('2026-01-01', NULL, 4, 4354.28, 8475.55, 14.00, 198.49, @UsuarioSeed);

INSERT INTO FaixasIRRF (InicioVigencia, FimVigencia, FaixaOrdem, ValorMinimo, ValorMaximo, Aliquota, ParcelaDeduzir, UsuarioCriacao) VALUES
('2026-01-01', NULL, 1, 0.00, 2428.80, 0.00, 0.00, @UsuarioSeed),
('2026-01-01', NULL, 2, 2428.81, 2826.65, 7.50, 182.16, @UsuarioSeed),
('2026-01-01', NULL, 3, 2826.66, 3751.05, 15.00, 394.16, @UsuarioSeed),
('2026-01-01', NULL, 4, 3751.06, 4664.68, 22.50, 675.49, @UsuarioSeed),
('2026-01-01', NULL, 5, 4664.69, NULL, 27.50, 908.73, @UsuarioSeed);

-- Redutor da Lei nº 15.270/2025 (Isenção até R$ 5.000,00 e redução gradual até R$ 7.350,00)
INSERT INTO RedutoresIRRF (InicioVigencia, FimVigencia, RendimentoMinimo, RendimentoMaximo, ValorFixoRedutor, FatorMultiplicadorRendimento, DescricaoRegra, UsuarioCriacao) VALUES
('2026-01-01', NULL, 0.00, 5000.00, 312.89, 0.000000, 'Isencao integral ate R$ 5.000,00 (Lei 15.270/2025)', @UsuarioSeed),
('2026-01-01', NULL, 5000.01, 7350.00, 978.62, 0.133145, 'Reducao gradual: 978,62 - (0,133145 x Rendimento Tributavel)', @UsuarioSeed);

INSERT INTO ParametrosLegais (InicioVigencia, FimVigencia, Chave, Valor, Descricao, UsuarioCriacao) VALUES
('2026-01-01', NULL, 'DEDUCAO_DEPENDENTE_IRRF', 189.5900, 'Deducao mensal por dependente legal na base do IRRF', @UsuarioSeed),
('2026-01-01', NULL, 'DESCONTO_SIMPLIFICADO_IRRF', 607.2000, 'Desconto simplificado mensal alternativo as deducoes legais (25% da faixa 1)', @UsuarioSeed),
('2026-01-01', NULL, 'TETO_SALARIO_FAMILIA', 1980.3800, 'Limite de remuneracao mensal para direito a cota de Salario-Familia', @UsuarioSeed),
('2026-01-01', NULL, 'COTA_SALARIO_FAMILIA', 67.5400, 'Valor unitario da cota mensal de Salario-Familia por filho elegivel', @UsuarioSeed),
('2026-01-01', NULL, 'SALARIO_MINIMO_NACIONAL', 1621.0000, 'Salario minimo nacional vigente', @UsuarioSeed),
('2026-01-01', NULL, 'ALIQUOTA_INSS_PATRONAL_PADRAO', 20.0000, 'Aliquota padrao INSS Patronal empresa sobre folha e provisoes (%)', @UsuarioSeed);

-- ============================================================================
-- 4. PARAMETRIZAÇÃO CONTÁBIL BÁSICA
-- ============================================================================

INSERT INTO ParametrizacaoContabil (EventoId, CentroCustoId, ContaDebitoId, ContaCreditoId, HistoricoPadrao, Ativo, UsuarioCriacao) VALUES
(
    (SELECT Id FROM Eventos WHERE Codigo = '001'),
    NULL,
    (SELECT Id FROM PlanoContas WHERE CodigoConta = '3.1.1.01.001'),
    (SELECT Id FROM PlanoContas WHERE CodigoConta = '2.1.2.01.001'),
    'Provisao de Salarios e Ordenados da Competencia',
    TRUE,
    @UsuarioSeed
),
(
    (SELECT Id FROM Eventos WHERE Codigo = '101'),
    NULL,
    (SELECT Id FROM PlanoContas WHERE CodigoConta = '2.1.2.01.001'),
    (SELECT Id FROM PlanoContas WHERE CodigoConta = '2.1.2.02.001'),
    'Retencao de INSS Segurados s/ Folha',
    TRUE,
    @UsuarioSeed
),
(
    (SELECT Id FROM Eventos WHERE Codigo = '102'),
    NULL,
    (SELECT Id FROM PlanoContas WHERE CodigoConta = '2.1.2.01.001'),
    (SELECT Id FROM PlanoContas WHERE CodigoConta = '2.1.2.02.002'),
    'Retencao de IRRF s/ Folha de Pagamento',
    TRUE,
    @UsuarioSeed
),
(
    (SELECT Id FROM Eventos WHERE Codigo = '904'),
    NULL,
    (SELECT Id FROM PlanoContas WHERE CodigoConta = '3.1.1.02.001'),
    (SELECT Id FROM PlanoContas WHERE CodigoConta = '2.1.2.02.003'),
    'Apuracao de FGTS Mensal sobre Folha',
    TRUE,
    @UsuarioSeed
);

-- ============================================================================
-- 5. CADASTROS FICTÍCIOS DE DEMONSTRAÇÃO (LGPD COMPLIANT - DADOS SINTÉTICOS)
-- ============================================================================

-- Colaborador 1: CLT Tradicional com dependente e Vale-Transporte (elegível a Salário-Família)
INSERT INTO Funcionarios (
    Matricula, NomeCompleto, Cpf, DataNascimento, EmailPessoal, TelefonePessoal,
    ContatoEmergenciaNome, ContatoEmergenciaTelefone, ModalidadeContrato, UnidadeSalario,
    ValorSalarioContratual, OptanteFgts, DataOpcaoFgts, DataAdmissao, Status,
    CentroCustoId, HorarioTrabalhoId, TipoVinculoId, BancoId, Agencia, ContaCorrente, ChavePix,
    UsuarioCriacao
) VALUES (
    'MAT-0001', 'Colaborador Teste Alfa', '00000000191', '1992-05-14', 'alfa.teste@exemplo.com.br', '85999990001',
    'Contato Emergencia Alfa', '85999990002', 'TRADICIONAL', 'MENSAL',
    1850.00, TRUE, '2025-02-01', '2025-02-01', 'ATIVO',
    (SELECT Id FROM CentrosCusto WHERE Codigo = 'CC-300'),
    (SELECT Id FROM HorariosTrabalho WHERE Codigo = 'HOR-220'),
    (SELECT Id FROM TiposVinculo WHERE Codigo = 'CLT-IND'),
    (SELECT Id FROM Bancos WHERE CodigoFebraban = '001'),
    '0001', '10001-0', 'alfa.teste@exemplo.com.br',
    @UsuarioSeed
);

-- Colaborador 2: CLT Tradicional faixa intermediária (testa Redutor Lei 15.270/2025)
INSERT INTO Funcionarios (
    Matricula, NomeCompleto, Cpf, DataNascimento, EmailPessoal, TelefonePessoal,
    ContatoEmergenciaNome, ContatoEmergenciaTelefone, ModalidadeContrato, UnidadeSalario,
    ValorSalarioContratual, OptanteFgts, DataOpcaoFgts, DataAdmissao, Status,
    CentroCustoId, HorarioTrabalhoId, TipoVinculoId, BancoId, Agencia, ContaCorrente, ChavePix,
    UsuarioCriacao
) VALUES (
    'MAT-0002', 'Colaborador Teste Beta', '00000000272', '1988-09-20', 'beta.teste@exemplo.com.br', '85999990003',
    'Contato Emergencia Beta', '85999990004', 'TRADICIONAL', 'MENSAL',
    6200.00, TRUE, '2024-06-10', '2024-06-10', 'ATIVO',
    (SELECT Id FROM CentrosCusto WHERE Codigo = 'CC-200'),
    (SELECT Id FROM HorariosTrabalho WHERE Codigo = 'HOR-200'),
    (SELECT Id FROM TiposVinculo WHERE Codigo = 'CLT-IND'),
    (SELECT Id FROM Bancos WHERE CodigoFebraban = '341'),
    '0202', '20002-1', 'beta.teste@exemplo.com.br',
    @UsuarioSeed
);

-- Colaborador 3: Contrato Intermitente (Horista, sem horário fixo, sem provisão)
INSERT INTO Funcionarios (
    Matricula, NomeCompleto, Cpf, DataNascimento, EmailPessoal, TelefonePessoal,
    ContatoEmergenciaNome, ContatoEmergenciaTelefone, ModalidadeContrato, UnidadeSalario,
    ValorSalarioContratual, OptanteFgts, DataOpcaoFgts, DataAdmissao, Status,
    CentroCustoId, HorarioTrabalhoId, TipoVinculoId, BancoId, Agencia, ContaCorrente, ChavePix,
    UsuarioCriacao
) VALUES (
    'MAT-0003', 'Colaborador Teste Gama', '00000000353', '1997-11-03', 'gama.teste@exemplo.com.br', '85999990005',
    'Contato Emergencia Gama', '85999990006', 'INTERMITENTE', 'HORISTA',
    25.00, TRUE, '2026-01-15', '2026-01-15', 'ATIVO',
    (SELECT Id FROM CentrosCusto WHERE Codigo = 'CC-300'),
    NULL,
    (SELECT Id FROM TiposVinculo WHERE Codigo = 'CLT-INT'),
    (SELECT Id FROM Bancos WHERE CodigoFebraban = '260'),
    '0001', '30003-2', 'gama.teste@exemplo.com.br',
    @UsuarioSeed
);

-- Dependente fictício do Colaborador Alfa (5 anos -> exige cartão de vacina)
INSERT INTO Dependentes (
    FuncionarioId, TipoParentescoId, NomeCompleto, Cpf, DataNascimento,
    IncideIrrf, IncideSalarioFamilia, PossuiInvalidez, UsuarioCriacao
) VALUES (
    (SELECT Id FROM Funcionarios WHERE Matricula = 'MAT-0001'),
    (SELECT Id FROM TiposParentesco WHERE CodigoEsocial = '03'),
    'Dependente Teste Alfa Junior', '00000000434', '2021-03-10',
    TRUE, TRUE, FALSE, @UsuarioSeed
);

-- Controle de documento de vacinação entregue em dia para o dependente fictício
INSERT INTO DependentesDocumentosSalarioFamilia (
    DependenteId, TipoDocumentoSalarioFamiliaId, AnoCompetenciaReferencia,
    SemestreReferencia, DataLimiteApresentacao, DataApresentacao, Observacao, UsuarioCriacao
) VALUES (
    (SELECT Id FROM Dependentes WHERE Cpf = '00000000434'),
    (SELECT Id FROM TiposDocumentoSalarioFamilia WHERE Codigo = 'CARTAO_VACINA'),
    2026, NULL, '2026-11-30', '2026-11-10', 'Comprovante ficticio validado para testes', @UsuarioSeed
);

-- Vale-Transporte vinculado ao Colaborador Alfa (2 passagens/dia)
INSERT INTO FuncionariosValeTransporte (
    FuncionarioId, TipoValeTransporteId, QuantidadeDiaria, PercentualDescontoLegal, DataInicio, DataFim, UsuarioCriacao
) VALUES (
    (SELECT Id FROM Funcionarios WHERE Matricula = 'MAT-0001'),
    (SELECT Id FROM TiposValeTransporte WHERE Codigo = 'VT-URB-01'),
    2, 6.00, '2025-02-01', NULL, @UsuarioSeed
);

-- Convocação Intermitente de exemplo para o Colaborador Gama
INSERT INTO ConvocacoesIntermitentes (
    FuncionarioId, CodigoConvocacao, DataConvocacao, DataInicioPrestacao,
    DataFimPrestacao, DataPagamentoPrevista, HorasTrabalhadas, StatusConvocacao, Observacao, UsuarioCriacao
) VALUES (
    (SELECT Id FROM Funcionarios WHERE Matricula = 'MAT-0003'),
    'CONV-2026-0001', '2026-11-01 09:00:00', '2026-11-05',
    '2026-11-10', '2026-11-12', 32.00, 'ENCERRADA', 'Convocacao de teste para validacao de recibo intermitente', @UsuarioSeed
);
