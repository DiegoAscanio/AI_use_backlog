<style>

/* Para Pandoc / KaTeX / MathJax / MathML inline */
math {
  font-family: "STIX Two Math", "Libertinus Math", "Cambria Math", math;
  line-height: normal;
}

table {
  width: 100%;
  border-collapse: collapse;
  margin: 1.5rem 0;
  font-size: 0.95rem;
}

th, td {
  border: 1px solid #333;
  padding: 0.6rem 0.8rem;
  text-align: left;
  vertical-align: top;
}

th {
  background-color: #f4f4f4;
  font-weight: 600;
}

/* Evita espaçamento excessivo nos parágrafos e listas gerados dentro das células */
td p:first-child,
td ul:first-child {
  margin-top: 0;
}

td p:last-child,
td ul:last-child {
  margin-bottom: 0;
}

td ul {
  padding-left: 1.2rem;
}

</style>

# [TÍTULO DO PROJETO DE PESQUISA]

> Modelo de README para projetos de pesquisa, por Ricardo Limongi (@limongi). Copie, adapte e use.

## Informações gerais

| Campo                      | Informação                                      |
| -------------------------- | ----------------------------------------------- |
| **Pesquisador(es)**        | [Nome completo]                                 |
| **Instituição / Programa** | [Instituição e programa]                        |
| **Orientador(a)**          | [Nome, se aplicável]                            |
| **Financiamento**          | [Agência e número do processo, se houver]       |
| **Data de início**         | [AAAA-MM-DD]                                    |
| **Última atualização**     | [AAAA-MM-DD]                                    |
| **Status**                 | [ ] Planejamento [ ] Em andamento [ ] Concluído |

---

## Resumo do projeto

[Objetivo da pesquisa em 3 a 5 linhas.]

## Pergunta de pesquisa

> [Pergunta principal]

Perguntas secundárias (se houver):

1. [Pergunta secundária 1]
2. [Pergunta secundária 2]

---

## Estrutura de pastas

```
NOME_DO_PROJETO/
├── 00_PLANEJAMENTO/        → cronograma, pré-projeto, formulários
├── 01_REVISAO_LITERATURA/  → artigos, fichamentos, mapas conceituais
├── 02_METODOLOGIA/         → instrumentos, protocolos, roteiros
├── 03_DADOS/
│   ├── brutos/             → dados originais (NUNCA modificar)
│   └── processados/        → dados tratados e limpos
├── 04_ANALISE/             → scripts, saídas, visualizações
├── 05_ESCRITA/             → versões do manuscrito
└── README.md               → este arquivo
```

---

## Diário de decisões

Registre cada decisão que muda o rumo do projeto. É o que mostra, a qualquer banca, editor ou comissão, como o trabalho foi construído.

+------------+------------------------+-------------------------+--------------+
| Data       | Decisão                | Motivo                  | Quem decidiu |
+============+========================+=========================+==============+
| 2026-11-30 | Trocar dimensão de     | Estudo de comparação    | Gustavo      |
|            | períodos por produtos  | das soluções            | Luciano      |
|            | na heurística de fix   | heurísticas e genéricas | Elisangela   |
|            | and optimize           | demonstrou que as       |              |
|            |                        | maiores diferenças      | Decidiram    |
|            |                        | dos valores das funções | ordenar a    |
|            |                        | objetivo eram           | investigação |
|            |                        | decorrentes de          | das          |
|            |                        | variáveis associadas    | diferenças   |
|            |                        | a produtos, como $IR$   | entre        |
|            |                        | e $IV$.                 | soluções     |
|            |                        |                         |              |
|            |                        | IA Gemini 4 Neon foi    | Diego        |
|            |                        | usada enquanto suporte  | identificou  |
|            |                        | para construção de      | a dimensão   |
|            |                        | funções de _score_      | de produtos  |
|            |                        | e conflitos para        | e construiu  |
|            |                        | seleção de produtos     | critérios    |
|            |                        | para fixação/liberação  | de fixação   |
|            |                        | na heurística           | com auxilio  |
|            |                        |                         | da IA        |
|            |                        |                         |              |
+------------+------------------------+-------------------------+--------------+
| 2026-15-12 | Trocar a heurística    | A heurística            | Diego        |
|            | Relax and Fix          | construtiva não tem     |              |
|            | (Construtiva) pelo uso | garantias de            |              |
|            | do método genérico     | factibilidade e a       |              |
|            |                        | resolução genérica dá   |              |
|            |                        | uma solução factível de |              |
|            |                        | origem para a etapa     |              |
|            |                        | fix and optimize        |              |
|            |                        |                         |              |
|            |                        | Num exemplo que eu fiz  |              |
|            |                        | RF $w=9, v=3$ a solução |              |
|            |                        | do solver de start      |              |
|            |                        | point obteve $Z=4.72e5$ |              |
|            |                        | iniciando de RF         |              |
|            |                        | $Z=5.19e5$ e o método   |              |
|            |                        | genérico alcançou       |              |
|            |                        | $Z=6.5e5$.              |              |
|            |                        |                         |              |
|            |                        | Gaps:                   |              |
|            |                        | - $59.68\%$ Genérico    |              |
|            |                        | - $48.32\%$ Inicio RF   |              |
|            |                        | - $48.32\%$ Inicio Slv. |              |
|            |                        |                         |              |
|            |                        | RPD:                    |              |
|            |                        | - $27.45\%$             |              |
|            |                        |                         |              |
+------------+------------------------+-------------------------+--------------+
|            |                        |                         |              |
+------------+------------------------+-------------------------+--------------+


---

## Registro de uso de IA

Preencha no dia em que usar. Na hora de entregar, a declaração está pronta (atende ao que pede a Portaria CNPq nº 3.004/2026: ferramenta e versão, etapa, finalidade e verificação).

+------------+----------------+-----------------+--------------+----------------+
| Data       | Ferramenta e   | Etapa           | Finalidade   | Como conferi   |
|            | versão         |                 |              |                |
+============+================+=================+==============+================+
| 2026-11-30 | Gemini Neon 4  | Metodologia     | Suporte      | Li, corrigi    |
|            |                |                 | na           | e integrei     |
|            |                |                 | elaboração   | o código       |
|            |                |                 | de funções   | gerado no      |
|            |                |                 | para         | corpo do       |
|            |                |                 | _scores_     | meu arquivo    |
|            |                |                 | e conflitos  | da heurística  |
|            |                |                 | de produtos  | fix and        |
|            |                |                 | para fixação | optimize       |
|            |                |                 | / liberação  | em julia       |
|            |                |                 | na etapa de  |                |
|            |                |                 | Fix and      |                |
|            |                |                 | Optimize     |                |
|            |                |                 |              |                |
+------------+----------------+-----------------+--------------+----------------+
| 2026-12-20 | Gemini Auto    | Resultados      | Suporte      | Solicitei      |
|            |                | de Experimentos | na elabora   | ao modelo      |
|            |                |                 | ção de       | que gerasse    |
|            |                |                 | tabelas      | um script      |
|            |                |                 | comparativas | python /       |
|            |                |                 | em Latex     | pandas         |
|            |                |                 |              | para processar |
|            |                |                 |              | os resultados  |
|            |                |                 |              | em json        |
|            |                |                 |              | e conferi      |
|            |                |                 |              | que a          |
|            |                |                 |              | formatação     |
|            |                |                 |              | final dos      |
|            |                |                 |              | dados          |
|            |                |                 |              | permaneceu     |
|            |                |                 |              | preservada.    |
|            |                |                 |              |                |
|            |                |                 |              | Técnica de     |
|            |                |                 |              | auditoria      |
|            |                |                 |              | de lógica.     |
|            |                |                 |              |                |
+------------+----------------+-----------------+--------------+----------------+

**Declaração (modelo):**

> Declaro que utilizei [ferramenta e versão] na etapa de [etapa], para [finalidade]. Todo o conteúdo gerado foi revisado e validado por mim, sem delegar a verificação a ferramentas de IA.

Se não usou IA: confira a regra do seu programa. Algumas já pedem a declaração também nesse caso.

### O que nunca entra em uma IA generativa

-   Dados pessoais ou sensíveis de participantes (LGPD)
-   Projetos, artigos ou relatórios de terceiros que você esteja avaliando
-   Material sigiloso ou ainda não publicado de outras pessoas

---

## Registro de versões

| Data       | Versão | Descrição da alteração | Autor  |
| ---------- | ------ | ---------------------- | ------ |
| AAAA-MM-DD | v1.0   | Criação do projeto     | [Nome] |
|            |        |                        |        |

---

## Ferramentas por função

Marque o que usa e anote a versão no Registro de uso de IA.

| Função                               | Exemplos                                   | Uso neste projeto |
| ------------------------------------ | ------------------------------------------ | ----------------- |
| Descoberta e validação de literatura | Consensus, Semantic Scholar, Perplexity    | [ ]               |
| Mapeamento de literatura             | Litmaps, Connected Papers, Research Rabbit | [ ]               |
| Leitura e análise de artigos         | SciSpace, Scite, Elicit                    | [ ]               |
| Gestão de referências                | Zotero, Mendeley, EndNote                  | [ ]               |
| Escrita e revisão                    | DeepL Write, Paperpal                      | [ ]               |

---

## Convenções de nomenclatura

-   Formato: `AAAA-MM-DD_descricao-breve_v1.extensao`
-   Exemplo: `2026-12-06_roteiro-entrevista_v1.docx`

Regras:

-   Letras minúsculas
-   Palavras separadas por hífen ou underline
-   Data no início e versão no fim
-   Sem espaços e sem acentos ou cedilha
-   Nunca "final", "final2" ou "agora-vai": use a versão

---

## Notas e observações

[Anotações sobre o andamento do projeto.]

---

## Licença e compartilhamento

Este projeto segue princípios de Ciência Aberta.

**Licença sugerida:** [CC BY 4.0 / CC BY-SA 4.0 / outra]
**Repositório público (se houver):** [link para OSF, GitHub etc.]

---

_Modelo de Ricardo Limongi (@limongi), adaptado do material do curso "Pesquisa Científica com Inteligência Artificial". Uso livre com crédito (CC BY 4.0)._
