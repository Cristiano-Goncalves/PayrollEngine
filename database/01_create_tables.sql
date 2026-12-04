-- ============================================================================
-- PAYROLL ENGINE - SCRIPT 01: CRIAÇÃO DAS TABELAS, PKs, UKs E CHECK CONSTRAINTS
-- SGBD: MySQL 8.0+ | Engine: InnoDB | Charset: utf8mb4
-- ============================================================================

CREATE DATABASE IF NOT EXISTS PayrollEngine
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE PayrollEngine;

-- ============================================================================
-- DOMÍNIO 1: TABELAS DE DOMÍNIO / TIPO (11 TABELAS)
-- ============================================================================

CREATE TABLE CentrosCusto (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(20) NOT NULL,
    Descricao VARCHAR(100) NOT NULL,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_CentrosCusto_Codigo UNIQUE (Codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE HorariosTrabalho (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(20) NOT NULL,
    Descricao VARCHAR(150) NOT NULL,
    CargaHorariaSemanal DECIMAL(5,2) NOT NULL,
    JornadaMensalHoras DECIMAL(6,2) NOT NULL,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_HorariosTrabalho_Codigo UNIQUE (Codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE TiposValeTransporte (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(20) NOT NULL,
    Descricao VARCHAR(100) NOT NULL,
    Operadora VARCHAR(100) NOT NULL,
    ValorTarifaAtual DECIMAL(18,2) NOT NULL,
    DataUltimaAtualizacaoTarifa DATE NOT NULL,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_TiposValeTransporte_Codigo UNIQUE (Codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE Bancos (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    CodigoFebraban VARCHAR(10) NOT NULL,
    NomeBanco VARCHAR(100) NOT NULL,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_Bancos_CodigoFebraban UNIQUE (CodigoFebraban)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE TiposVinculo (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(20) NOT NULL,
    Descricao VARCHAR(100) NOT NULL,
    CodigoCategoriaEsocial VARCHAR(10) NOT NULL,
    AliquotaFgtsPadrao DECIMAL(5,2) NOT NULL DEFAULT 8.00,
    GeraProvisao BOOLEAN NOT NULL DEFAULT TRUE,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_TiposVinculo_Codigo UNIQUE (Codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE TiposParentesco (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    CodigoEsocial VARCHAR(10) NOT NULL,
    Descricao VARCHAR(100) NOT NULL,
    PermiteSalarioFamilia BOOLEAN NOT NULL DEFAULT FALSE,
    IdadeLimiteIrrf INT NULL,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_TiposParentesco_CodigoEsocial UNIQUE (CodigoEsocial)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE PlanoContas (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    CodigoConta VARCHAR(30) NOT NULL,
    Descricao VARCHAR(150) NOT NULL,
    Natureza VARCHAR(15) NOT NULL,
    AceitaLancamento BOOLEAN NOT NULL DEFAULT TRUE,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_PlanoContas_CodigoConta UNIQUE (CodigoConta),
    CONSTRAINT CK_PlanoContas_Natureza CHECK (Natureza IN ('DEVEDORA', 'CREDORA'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE TiposFolha (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(20) NOT NULL,
    Descricao VARCHAR(100) NOT NULL,
    TributacaoExclusivaIrrf BOOLEAN NOT NULL DEFAULT FALSE,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_TiposFolha_Codigo UNIQUE (Codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE TiposDocumentoPagamento (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(30) NOT NULL,
    Descricao VARCHAR(100) NOT NULL,
    ExigeDadosBancarios BOOLEAN NOT NULL DEFAULT FALSE,
    ExigeCodigoBarras BOOLEAN NOT NULL DEFAULT FALSE,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_TiposDocumentoPagamento_Codigo UNIQUE (Codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE TiposDocumentoSalarioFamilia (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(30) NOT NULL,
    Descricao VARCHAR(100) NOT NULL,
    IdadeMinimaAnos INT NOT NULL DEFAULT 0,
    IdadeMaximaAnos INT NOT NULL DEFAULT 14,
    PeriodicidadeMeses INT NOT NULL DEFAULT 12,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_TiposDocSalFamilia_Codigo UNIQUE (Codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE NaturezasRubrica (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(30) NOT NULL,
    CodigoEsocial VARCHAR(10) NOT NULL,
    Descricao VARCHAR(120) NOT NULL,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_NaturezasRubrica_Codigo UNIQUE (Codigo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- DOMÍNIO 2: PESSOAL E CONTRATOS (6 TABELAS)
-- ============================================================================

CREATE TABLE Funcionarios (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Matricula VARCHAR(20) NOT NULL,
    NomeCompleto VARCHAR(150) NOT NULL,
    Cpf CHAR(11) NOT NULL,
    DataNascimento DATE NOT NULL,
    EmailPessoal VARCHAR(150) NULL,
    TelefonePessoal VARCHAR(20) NOT NULL,
    ContatoEmergenciaNome VARCHAR(150) NOT NULL,
    ContatoEmergenciaTelefone VARCHAR(20) NOT NULL,
    ModalidadeContrato VARCHAR(20) NOT NULL DEFAULT 'TRADICIONAL',
    UnidadeSalario VARCHAR(15) NOT NULL DEFAULT 'MENSAL',
    ValorSalarioContratual DECIMAL(18,2) NOT NULL,
    OptanteFgts BOOLEAN NOT NULL DEFAULT TRUE,
    DataOpcaoFgts DATE NULL,
    DataAdmissao DATE NOT NULL,
    DataDemissao DATE NULL,
    DataFimExperienciaInicial DATE NULL,
    DataFimExperienciaProrrogada DATE NULL,
    Status VARCHAR(15) NOT NULL DEFAULT 'ATIVO',
    CentroCustoId INT NOT NULL,
    HorarioTrabalhoId INT NULL,
    TipoVinculoId INT NOT NULL,
    BancoId INT NULL,
    Agencia VARCHAR(15) NULL,
    ContaCorrente VARCHAR(25) NULL,
    ChavePix VARCHAR(150) NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_Funcionarios_Matricula UNIQUE (Matricula),
    CONSTRAINT UK_Funcionarios_Cpf UNIQUE (Cpf),
    CONSTRAINT CK_Funcionarios_Modalidade CHECK (ModalidadeContrato IN ('TRADICIONAL', 'INTERMITENTE')),
    CONSTRAINT CK_Funcionarios_UnidadeSalario CHECK (UnidadeSalario IN ('MENSAL', 'HORISTA', 'DIARISTA')),
    CONSTRAINT CK_Funcionarios_Status CHECK (Status IN ('ATIVO', 'AFASTADO', 'FERIAS', 'DEMITIDO'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE Dependentes (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FuncionarioId INT NOT NULL,
    TipoParentescoId INT NOT NULL,
    NomeCompleto VARCHAR(150) NOT NULL,
    Cpf CHAR(11) NULL,
    DataNascimento DATE NOT NULL,
    IncideIrrf BOOLEAN NOT NULL DEFAULT TRUE,
    IncideSalarioFamilia BOOLEAN NOT NULL DEFAULT FALSE,
    PossuiInvalidez BOOLEAN NOT NULL DEFAULT FALSE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE DependentesDocumentosSalarioFamilia (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    DependenteId INT NOT NULL,
    TipoDocumentoSalarioFamiliaId INT NOT NULL,
    AnoCompetenciaReferencia INT NOT NULL,
    SemestreReferencia INT NULL,
    DataLimiteApresentacao DATE NOT NULL,
    DataApresentacao DATE NULL,
    Observacao VARCHAR(200) NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE PensoesAlimenticias (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FuncionarioId INT NOT NULL,
    DependenteId INT NULL,
    BeneficiarioNome VARCHAR(150) NOT NULL,
    BeneficiarioCpf CHAR(11) NOT NULL,
    TipoCalculo VARCHAR(30) NOT NULL,
    PercentualOuValor DECIMAL(18,4) NOT NULL,
    IncideSobreFerias BOOLEAN NOT NULL DEFAULT TRUE,
    IncideSobreDecimoTerceiro BOOLEAN NOT NULL DEFAULT TRUE,
    DataInicioVigencia DATE NOT NULL,
    DataFimVigencia DATE NULL,
    BancoId INT NULL,
    Agencia VARCHAR(15) NULL,
    ContaCorrente VARCHAR(25) NULL,
    ChavePix VARCHAR(150) NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT CK_PensoesAlimenticias_TipoCalculo CHECK (TipoCalculo IN ('PERCENTUAL_LIQUIDO', 'PERCENTUAL_BRUTO', 'VALOR_FIXO', 'PERCENTUAL_SALARIO_MINIMO'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE FuncionariosValeTransporte (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FuncionarioId INT NOT NULL,
    TipoValeTransporteId INT NOT NULL,
    QuantidadeDiaria INT NOT NULL,
    PercentualDescontoLegal DECIMAL(5,2) NOT NULL DEFAULT 6.00,
    DataInicio DATE NOT NULL,
    DataFim DATE NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE ConvocacoesIntermitentes (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FuncionarioId INT NOT NULL,
    CodigoConvocacao VARCHAR(30) NOT NULL,
    DataConvocacao DATETIME NOT NULL,
    DataInicioPrestacao DATE NOT NULL,
    DataFimPrestacao DATE NOT NULL,
    DataPagamentoPrevista DATE NOT NULL,
    HorasTrabalhadas DECIMAL(6,2) NOT NULL,
    StatusConvocacao VARCHAR(15) NOT NULL DEFAULT 'ACEITA',
    Observacao VARCHAR(200) NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_ConvocacoesIntermitentes_Codigo UNIQUE (CodigoConvocacao),
    CONSTRAINT CK_ConvocacoesIntermitentes_Status CHECK (StatusConvocacao IN ('CONVOCADO', 'ACEITA', 'RECUSADA', 'ENCERRADA'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- DOMÍNIO 3: TABELAS LEGAIS, MOTOR DE FOLHA E PROVISÕES (7 TABELAS)
-- ============================================================================

CREATE TABLE Eventos (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Codigo VARCHAR(10) NOT NULL,
    Descricao VARCHAR(120) NOT NULL,
    Tipo CHAR(1) NOT NULL,
    IncideInss BOOLEAN NOT NULL DEFAULT FALSE,
    IncideIrrf BOOLEAN NOT NULL DEFAULT FALSE,
    IncideFgts BOOLEAN NOT NULL DEFAULT FALSE,
    NaturezaRubricaId INT NULL,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT UK_Eventos_Codigo UNIQUE (Codigo),
    CONSTRAINT CK_Eventos_Tipo CHECK (Tipo IN ('P', 'D', 'B'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE FaixasINSS (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    InicioVigencia DATE NOT NULL,
    FimVigencia DATE NULL,
    FaixaOrdem INT NOT NULL,
    ValorMinimo DECIMAL(18,2) NOT NULL,
    ValorMaximo DECIMAL(18,2) NOT NULL,
    Aliquota DECIMAL(5,2) NOT NULL,
    ParcelaDeduzir DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE FaixasIRRF (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    InicioVigencia DATE NOT NULL,
    FimVigencia DATE NULL,
    FaixaOrdem INT NOT NULL,
    ValorMinimo DECIMAL(18,2) NOT NULL,
    ValorMaximo DECIMAL(18,2) NULL,
    Aliquota DECIMAL(5,2) NOT NULL,
    ParcelaDeduzir DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE RedutoresIRRF (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    InicioVigencia DATE NOT NULL,
    FimVigencia DATE NULL,
    RendimentoMinimo DECIMAL(18,2) NOT NULL,
    RendimentoMaximo DECIMAL(18,2) NOT NULL,
    ValorFixoRedutor DECIMAL(18,2) NOT NULL,
    FatorMultiplicadorRendimento DECIMAL(10,6) NOT NULL DEFAULT 0.000000,
    DescricaoRegra VARCHAR(150) NOT NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE ParametrosLegais (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    InicioVigencia DATE NOT NULL,
    FimVigencia DATE NULL,
    Chave VARCHAR(60) NOT NULL,
    Valor DECIMAL(18,4) NOT NULL,
    Descricao VARCHAR(200) NOT NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE HistoricoCalculos (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FuncionarioId INT NOT NULL,
    TipoFolhaId INT NOT NULL,
    ConvocacaoIntermitenteId INT NULL,
    DataCompetencia DATE NOT NULL,
    DataPagamento DATE NOT NULL,
    BaseCalculoInss DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    DescontoInss DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    BaseCalculoIrrf DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    TipoDeducaoIrrfAplicada VARCHAR(25) NOT NULL,
    DescontoIrrf DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    BaseCalculoFgts DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    ValorFgts DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    TotalProventos DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    TotalDescontos DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    SalarioLiquido DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    DetalhamentoJson JSON NOT NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE ProvisoesMensais (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    FuncionarioId INT NOT NULL,
    DataCompetencia DATE NOT NULL,
    TipoProvisao VARCHAR(20) NOT NULL,
    AvosAdquiridos INT NOT NULL,
    SaldoAnterior DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    ValorProvisaoMes DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    ValorBaixaMes DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    SaldoAtual DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    ValorInssPatronal DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    ValorFgts DECIMAL(18,2) NOT NULL DEFAULT 0.00,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT CK_ProvisoesMensais_Tipo CHECK (TipoProvisao IN ('FERIAS', 'DECIMO_TERCEIRO'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- DOMÍNIO 4: BACK-OFFICE CONTÁBIL E FINANCEIRO (4 TABELAS)
-- ============================================================================

CREATE TABLE ParametrizacaoContabil (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    EventoId INT NOT NULL,
    CentroCustoId INT NULL,
    ContaDebitoId INT NOT NULL,
    ContaCreditoId INT NOT NULL,
    HistoricoPadrao VARCHAR(200) NOT NULL,
    Ativo BOOLEAN NOT NULL DEFAULT TRUE,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE LancamentosContabeis (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    DataCompetencia DATE NOT NULL,
    DataLancamento DATE NOT NULL,
    CentroCustoId INT NOT NULL,
    ContaDebitoId INT NOT NULL,
    ContaCreditoId INT NOT NULL,
    Valor DECIMAL(18,2) NOT NULL,
    Historico VARCHAR(250) NOT NULL,
    LoteIntegracao VARCHAR(40) NOT NULL,
    StatusIntegracao VARCHAR(15) NOT NULL DEFAULT 'PENDENTE',
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT CK_LancamentosContabeis_Status CHECK (StatusIntegracao IN ('PENDENTE', 'INTEGRADO', 'ERRO'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE TitulosFinanceiros (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    DataCompetencia DATE NOT NULL,
    DataVencimento DATE NOT NULL,
    TipoTitulo VARCHAR(20) NOT NULL,
    TipoDocumentoPagamentoId INT NOT NULL,
    ModoAgrupamento VARCHAR(15) NOT NULL,
    FuncionarioId INT NULL,
    DescricaoFavorecido VARCHAR(150) NOT NULL,
    ValorTotal DECIMAL(18,2) NOT NULL,
    CodigoBarrasOuLinhaDigitavel VARCHAR(100) NULL,
    StatusPagamento VARCHAR(20) NOT NULL DEFAULT 'ABERTO',
    DataPagamentoEfetivo DATE NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UsuarioAlteracao VARCHAR(100) NULL,
    DataAlteracao DATETIME NULL,
    CONSTRAINT CK_TitulosFinanceiros_TipoTitulo CHECK (TipoTitulo IN ('SALARIO_LIQUIDO', 'DARF_INSS', 'DARF_IRRF', 'FGTS_DIGITAL', 'PENSAO', 'FORNECEDOR')),
    CONSTRAINT CK_TitulosFinanceiros_Agrupamento CHECK (ModoAgrupamento IN ('INDIVIDUAL', 'AGLUTINADO')),
    CONSTRAINT CK_TitulosFinanceiros_Status CHECK (StatusPagamento IN ('ABERTO', 'ENVIADO_BANCO', 'VENCIDO', 'PAGO', 'CANCELADO'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE TitulosFinanceirosItens (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    TituloFinanceiroId INT NOT NULL,
    FuncionarioId INT NOT NULL,
    BancoId INT NULL,
    Agencia VARCHAR(15) NULL,
    ContaCorrente VARCHAR(25) NULL,
    ChavePix VARCHAR(150) NULL,
    ValorLiquido DECIMAL(18,2) NOT NULL,
    UsuarioCriacao VARCHAR(100) NOT NULL,
    DataCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
