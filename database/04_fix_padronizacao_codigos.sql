-- ============================================================================
-- PAYROLL ENGINE - SCRIPT 04: CORREÇÃO DE PADRONIZAÇÃO NUMÉRICA (CC E MATRÍCULA)
-- SGBD: MySQL 8.0+ | Executar no banco já populado pelo script 03
-- ============================================================================

USE PayrollEngine;

START TRANSACTION;

-- 1. Padronização dos Códigos de Centro de Custo (apenas números)
UPDATE CentrosCusto SET Codigo = '100', UsuarioAlteracao = 'SYSTEM_FIX', DataAlteracao = NOW() WHERE Codigo = 'CC-100';
UPDATE CentrosCusto SET Codigo = '200', UsuarioAlteracao = 'SYSTEM_FIX', DataAlteracao = NOW() WHERE Codigo = 'CC-200';
UPDATE CentrosCusto SET Codigo = '300', UsuarioAlteracao = 'SYSTEM_FIX', DataAlteracao = NOW() WHERE Codigo = 'CC-300';

-- 2. Padronização das Matrículas dos Funcionários (apenas números)
UPDATE Funcionarios SET Matricula = '0001', UsuarioAlteracao = 'SYSTEM_FIX', DataAlteracao = NOW() WHERE Matricula = 'MAT-0001';
UPDATE Funcionarios SET Matricula = '0002', UsuarioAlteracao = 'SYSTEM_FIX', DataAlteracao = NOW() WHERE Matricula = 'MAT-0002';
UPDATE Funcionarios SET Matricula = '0003', UsuarioAlteracao = 'SYSTEM_FIX', DataAlteracao = NOW() WHERE Matricula = 'MAT-0003';

-- 3. Padronização dos Códigos de Convocação Intermitente (apenas números)
UPDATE ConvocacoesIntermitentes SET CodigoConvocacao = '20260001', UsuarioAlteracao = 'SYSTEM_FIX', DataAlteracao = NOW() WHERE CodigoConvocacao = 'CONV-2026-0001';

COMMIT;
