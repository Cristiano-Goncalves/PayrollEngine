-- ============================================================================
-- PAYROLL ENGINE - SCRIPT 02: CRIAÇÃO DAS CHAVES ESTRANGEIRAS (FOREIGN KEYS)
-- SGBD: MySQL 8.0+ | Executar após o script 01_create_tables.sql
-- ============================================================================

USE PayrollEngine;

-- ----------------------------------------------------------------------------
-- RELACIONAMENTOS: FUNCIONARIOS
-- ----------------------------------------------------------------------------
ALTER TABLE Funcionarios
    ADD CONSTRAINT FK_Funcionarios_CentrosCusto
        FOREIGN KEY (CentroCustoId) REFERENCES CentrosCusto (Id),
    ADD CONSTRAINT FK_Funcionarios_HorariosTrabalho
        FOREIGN KEY (HorarioTrabalhoId) REFERENCES HorariosTrabalho (Id),
    ADD CONSTRAINT FK_Funcionarios_TiposVinculo
        FOREIGN KEY (TipoVinculoId) REFERENCES TiposVinculo (Id),
    ADD CONSTRAINT FK_Funcionarios_Bancos
        FOREIGN KEY (BancoId) REFERENCES Bancos (Id);

-- ----------------------------------------------------------------------------
-- RELACIONAMENTOS: DEPENDENTES E SALÁRIO-FAMÍLIA
-- ----------------------------------------------------------------------------
ALTER TABLE Dependentes
    ADD CONSTRAINT FK_Dependentes_Funcionarios
        FOREIGN KEY (FuncionarioId) REFERENCES Funcionarios (Id),
    ADD CONSTRAINT FK_Dependentes_TiposParentesco
        FOREIGN KEY (TipoParentescoId) REFERENCES TiposParentesco (Id);

ALTER TABLE DependentesDocumentosSalarioFamilia
    ADD CONSTRAINT FK_DepDocsSalFamilia_Dependentes
        FOREIGN KEY (DependenteId) REFERENCES Dependentes (Id),
    ADD CONSTRAINT FK_DepDocsSalFamilia_TiposDocumento
        FOREIGN KEY (TipoDocumentoSalarioFamiliaId) REFERENCES TiposDocumentoSalarioFamilia (Id);

-- ----------------------------------------------------------------------------
-- RELACIONAMENTOS: PENSÕES ALIMENTÍCIAS, VALE-TRANSPORTE E INTERMITENTES
-- ----------------------------------------------------------------------------
ALTER TABLE PensoesAlimenticias
    ADD CONSTRAINT FK_PensoesAlimenticias_Funcionarios
        FOREIGN KEY (FuncionarioId) REFERENCES Funcionarios (Id),
    ADD CONSTRAINT FK_PensoesAlimenticias_Dependentes
        FOREIGN KEY (DependenteId) REFERENCES Dependentes (Id),
    ADD CONSTRAINT FK_PensoesAlimenticias_Bancos
        FOREIGN KEY (BancoId) REFERENCES Bancos (Id);

ALTER TABLE FuncionariosValeTransporte
    ADD CONSTRAINT FK_FuncValeTransporte_Funcionarios
        FOREIGN KEY (FuncionarioId) REFERENCES Funcionarios (Id),
    ADD CONSTRAINT FK_FuncValeTransporte_TiposValeTransporte
        FOREIGN KEY (TipoValeTransporteId) REFERENCES TiposValeTransporte (Id);

ALTER TABLE ConvocacoesIntermitentes
    ADD CONSTRAINT FK_ConvocacoesIntermitentes_Funcionarios
        FOREIGN KEY (FuncionarioId) REFERENCES Funcionarios (Id);

-- ----------------------------------------------------------------------------
-- RELACIONAMENTOS: EVENTOS, HISTÓRICO DE CÁLCULOS E PROVISÕES
-- ----------------------------------------------------------------------------
ALTER TABLE Eventos
    ADD CONSTRAINT FK_Eventos_NaturezasRubrica
        FOREIGN KEY (NaturezaRubricaId) REFERENCES NaturezasRubrica (Id);

ALTER TABLE HistoricoCalculos
    ADD CONSTRAINT FK_HistoricoCalculos_Funcionarios
        FOREIGN KEY (FuncionarioId) REFERENCES Funcionarios (Id),
    ADD CONSTRAINT FK_HistoricoCalculos_TiposFolha
        FOREIGN KEY (TipoFolhaId) REFERENCES TiposFolha (Id),
    ADD CONSTRAINT FK_HistoricoCalculos_ConvocacoesIntermitentes
        FOREIGN KEY (ConvocacaoIntermitenteId) REFERENCES ConvocacoesIntermitentes (Id);

ALTER TABLE ProvisoesMensais
    ADD CONSTRAINT FK_ProvisoesMensais_Funcionarios
        FOREIGN KEY (FuncionarioId) REFERENCES Funcionarios (Id);

-- ----------------------------------------------------------------------------
-- RELACIONAMENTOS: CONTABILIDADE E FINANCEIRO
-- ----------------------------------------------------------------------------
ALTER TABLE ParametrizacaoContabil
    ADD CONSTRAINT FK_ParametrizacaoContabil_Eventos
        FOREIGN KEY (EventoId) REFERENCES Eventos (Id),
    ADD CONSTRAINT FK_ParametrizacaoContabil_CentrosCusto
        FOREIGN KEY (CentroCustoId) REFERENCES CentrosCusto (Id),
    ADD CONSTRAINT FK_ParametrizacaoContabil_ContaDebito
        FOREIGN KEY (ContaDebitoId) REFERENCES PlanoContas (Id),
    ADD CONSTRAINT FK_ParametrizacaoContabil_ContaCredito
        FOREIGN KEY (ContaCreditoId) REFERENCES PlanoContas (Id);

ALTER TABLE LancamentosContabeis
    ADD CONSTRAINT FK_LancamentosContabeis_CentrosCusto
        FOREIGN KEY (CentroCustoId) REFERENCES CentrosCusto (Id),
    ADD CONSTRAINT FK_LancamentosContabeis_ContaDebito
        FOREIGN KEY (ContaDebitoId) REFERENCES PlanoContas (Id),
    ADD CONSTRAINT FK_LancamentosContabeis_ContaCredito
        FOREIGN KEY (ContaCreditoId) REFERENCES PlanoContas (Id);

ALTER TABLE TitulosFinanceiros
    ADD CONSTRAINT FK_TitulosFinanceiros_TiposDocumentoPagamento
        FOREIGN KEY (TipoDocumentoPagamentoId) REFERENCES TiposDocumentoPagamento (Id),
    ADD CONSTRAINT FK_TitulosFinanceiros_Funcionarios
        FOREIGN KEY (FuncionarioId) REFERENCES Funcionarios (Id);

ALTER TABLE TitulosFinanceirosItens
    ADD CONSTRAINT FK_TitulosFinanceirosItens_TitulosFinanceiros
        FOREIGN KEY (TituloFinanceiroId) REFERENCES TitulosFinanceiros (Id),
    ADD CONSTRAINT FK_TitulosFinanceirosItens_Funcionarios
        FOREIGN KEY (FuncionarioId) REFERENCES Funcionarios (Id),
    ADD CONSTRAINT FK_TitulosFinanceirosItens_Bancos
        FOREIGN KEY (BancoId) REFERENCES Bancos (Id);
