# PayrollEngine

![Status](https://img.shields.io/badge/Status-Em%20Desenvolvimento-blue?style=for-the-badge)
![C#](https://img.shields.io/badge/C%23-239120?style=for-the-badge&logo=c-sharp&logoColor=white)
![.NET](https://img.shields.io/badge/.NET-512BD4?style=for-the-badge&logo=dotnet&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL%208.0+-005C84?style=for-the-badge&logo=mysql&logoColor=white)

> Motor de Folha de Pagamento, Provisões Trabalhistas e Integração Contábil/Financeira projetado em conformidade com a CLT, eSocial e Lei nº 15.270/2025.

---

## Visão Geral da Arquitetura

O sistema separa as regras tributárias do código-fonte por meio de tabelas temporais parametrizáveis no MySQL, garantindo histórico imutável de cálculos e integração transacional entre os módulos de Departamento Pessoal e Back-Office.

```mermaid
flowchart LR
    subgraph PESSOAL [1. Dominio Pessoal e Contratos]
        direction TB
        F[Funcionarios e Vinculos]
        D[Dependentes e Salario-Familia]
        B[VT e Pensao Alimenticia]
        I[Convocacoes Intermitentes]
    end

    subgraph MOTOR [2. Motor de Folha e Provisoes]
        direction TB
        L[(Tabelas Legais - INSS e IRRF)]
        C[[Motor de Calculo - Competencia vs Caixa]]
        P[[Motor de Provisoes - 13o e Ferias]]
        H[(Historico Imutavel JSON)]
    end

    subgraph BACKOFFICE [3. Integracao Back-Office]
        direction TB
        CTB[Contabilidade - Partidas Dobradas]
        FIN[Contas a Pagar - Individual ou CNAB]
    end

    PESSOAL --> C
    L --> C
    C --> H
    H --> P
    H --> CTB
    P --> CTB
    H --> FIN
```

---

## Regime de Competência vs. Regime de Caixa

O motor de cálculo trata as duas datas-chave da legislação brasileira de forma independente:

```mermaid
sequenceDiagram
    autonumber
    participant Op as Fechamento Folha
    participant Comp as Data Competencia
    participant Caixa as Data Pagamento
    participant Hist as Historico e Back-Office

    Op->>Comp: Apura INSS, FGTS, VT, Salario-Familia e Provisoes
    Op->>Caixa: Soma rendimentos pagos no mes civil
    Caixa->>Caixa: Compara Deducoes Legais vs Desconto Simplificado
    Caixa->>Caixa: Aplica Tabela IRRF + Redutor Lei 15.270/2025
    Comp-->>Hist: Consolida encargos e bases da competencia
    Caixa-->>Hist: Consolida retencao de IRRF e liquido a pagar
```

---

## Escopo Funcional

- **Gestão Contratual e Pessoal:** Controle de vínculos (Empregado, Estagiário, Jovem Aprendiz, Diretor), contratos de experiência com prorrogação, jornada mensal, dependentes, pensões alimentícias, vale-transporte e convocações de trabalho intermitente.
- **Controle Legal de Salário-Família:** Gestão de prazos e entregas periódicas de cartão de vacinação e declaração de frequência escolar para liberação ou bloqueio automático de cotas.
- **Provisões Mensais:** Apuração mensal de avos de Férias + 1/3 Constitucional, 13º Salário e encargos incidentes (INSS Patronal e FGTS), com absorção automática de reajustes salariais.
- **Back-Office Integrado:**
  - **Contabilidade:** Lotes de partidas dobradas (Débito/Crédito) rateados por Centro de Custo.
  - **Financeiro:** Títulos no Contas a Pagar para líquidos salariais (individual ou aglutinado em borderô/CNAB), pensões judiciais e guias tributárias (DARF e FGTS Digital).

---

## Documentação Técnica

| Documento | Descrição |
| :--- | :--- |
| **[01. Requisitos](docs/01-requisitos.md)** | Requisitos Funcionais (RF01–RF15) e Não Funcionais (RNF01–RNF05). |
| **[02. Arquitetura de Dados](docs/02-arquitetura-dados.md)** | Inventário das 28 tabelas MySQL (InnoDB), DER completo e `CHECK CONSTRAINTS`. |
| **[03. Fluxo de Fechamento](docs/03-fluxo-fechamento.md)** | Pipeline lógico das 5 etapas do fechamento mensal e regras críticas. |

---

## Roadmap de Desenvolvimento

- [x] **Fase 1:** Modelagem de dados (28 tabelas normalizadas), definição de requisitos e fluxo lógico.
- [x] **Fase 2:** Scripts DDL do MySQL (`database/01_create_tables.sql` e `database/02_create_foreign_keys.sql`) e carga inicial (`database/03_seed_dados_iniciais.sql`).
- [ ] **Fase 3:** Implementação da API REST — Domínio Pessoal e Tabelas Auxiliares.
- [ ] **Fase 4:** Implementação do Motor de Cálculo da Folha (INSS, IRRF, FGTS, Benefícios e Intermitentes).
- [ ] **Fase 5:** Implementação do Motor de Provisões Mensais (Férias e 13º Salário).
- [ ] **Fase 6:** Integração Contábil e Financeira (Contas a Pagar individual e aglutinado).

---

## Autor

**Cristiano Gonçalves**

<a href="https://www.linkedin.com/in/cristianogoncalves86" target="_blank" rel="noopener noreferrer">
  <img src="https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn" />
</a>
<a href="https://github.com/Cristiano-Goncalves" target="_blank" rel="noopener noreferrer">
  <img src="https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white" alt="GitHub" />
</a>

---

## Licença

Copyright © 2026 **Cristiano Gonçalves**. Todos os direitos reservados.  
Consulte o arquivo [LICENSE](LICENSE) para detalhes sobre os termos de uso e restrições comerciais.
