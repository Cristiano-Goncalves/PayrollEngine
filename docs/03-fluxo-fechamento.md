# Fluxo Lógico de Execução — Fechamento Mensal

O processamento da folha segue cinco etapas sequenciais dentro de uma transação única (InnoDB), garantindo consistência entre os valores calculados no holerite, o saldo de provisões e os registros enviados à Contabilidade e ao Contas a Pagar.

## Diagrama de Execução

```text
[ETAPA 1: PRÉ-VALIDAÇÕES CADASTRAIS]
   │  ├── Filtra funcionários ativos (Tradicionais vs. Intermitentes)
   │  ├── Verifica vencimentos de contrato de experiência
   │  ├── Checa prazos de documentos do Salário-Família (Vacina / Escola)
   │  └── Calcula custo e teto de 6% do Vale-Transporte ativo
   ▼
[ETAPA 2: MOTOR DE CÁLCULO DA FOLHA]
   │  ├── Apura eventos lançados ('P', 'D', 'B') + eventos automáticos
   │  ├── Contrato Intermitente: apura horas + Férias Proporcionais + 1/3 + 13º Proporcional
   │  ├── INSS (Competência): aplica faixa progressiva e teto da DataCompetencia
   │  ├── FGTS (Competência): verifica OptanteFgts e aplica alíquota do TipoVinculo
   │  ├── IRRF (Caixa - DataPagamento):
   │  │     ├── Acumula rendimentos pagos no mesmo mês civil
   │  │     ├── Compara Deduções Legais vs. Desconto Simplificado (menor base)
   │  │     └── Aplica tabela progressiva + Redutor Lei nº 15.270/2025
   │  └── Persiste retrato completo em HistoricoCalculos (coluna JSON)
   ▼
[ETAPA 3: MOTOR DE PROVISÕES MENSAIS]
   │  ├── Seleciona funcionários com TipoVinculo.GeraProvisao = TRUE
   │  ├── Apura avos adquiridos no mês (mínimo 15 dias trabalhados)
   │  ├── Calcula saldo acumulado de Férias + 1/3 e 13º - saldo anterior - baixas
   │  ├── Apura encargos incidentes (INSS Patronal e FGTS)
   │  └── Persiste em ProvisoesMensais
   ▼
[ETAPA 4: INTEGRAÇÃO CONTÁBIL]
   │  ├── Cruza eventos calculados e provisões com ParametrizacaoContabil
   │  ├── Agrupa valores por CentroCustoId, ContaDebitoId e ContaCreditoId
   │  └── Gera lote equilibrado (Débito = Crédito) em LancamentosContabeis
   ▼
[ETAPA 5: INTEGRAÇÃO FINANCEIRA (CONTAS A PAGAR)]
      ├── Gera títulos de Salário Líquido (Individual ou Lote Aglutinado + Itens)
      ├── Gera títulos individuais de Pensão Alimentícia por beneficiário
      ├── Consolida guias tributárias (DARF INSS, DARF IRRF, Guia FGTS Digital)
      └── Define TipoDocumentoPagamento, DataVencimento e status 'ABERTO'
```

## Detalhamento das Regras Críticas

1. **Dualidade de Datas (Competência vs. Caixa):** Toda rotina de cálculo recebe explicitamente `DataCompetencia` e `DataPagamento`. Alterações na tabela de INSS respeitam o mês trabalhado, enquanto alterações na tabela de IRRF e na faixa de isenção da Lei nº 15.270/2025 obedecem à data em que o recurso financeiro é disponibilizado ao trabalhador.
2. **Isolamento de Contratos Intermitentes:** Como o trabalhador intermitente recebe férias proporcionais (+1/3) e 13º salário proporcional em cada recibo de convocação, o motor de provisões ignora esses vínculos para evitar duplicidade de passivo trabalhista.
3. **Flexibilidade Financeira:** O encerramento permite parametrizar se o pagamento líquido será enviado ao Contas a Pagar como títulos individuais por CPF ou consolidado em um único borderô bancário (`TitulosFinanceiros`) acompanhado da relação analítica de créditos (`TitulosFinanceirosItens`).
