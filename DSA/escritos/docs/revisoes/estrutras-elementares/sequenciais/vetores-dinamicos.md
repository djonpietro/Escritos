# Revisão — `estrutras-elementares/sequenciais/vetores-dinamicos.tex`

Levantamento feito em 2026-12-13. Números de linha referem-se ao `.tex` nessa
data e podem ter deslocado.

Estão corretos: Busca-Vetor (o curto-circuito do **e** evita ler `S[num_elem]`),
Insere-Vetor (inclusive com $i = \texttt{num\_elem}$ e com o vetor vazio), a cópia em
Realoca-Vetor, Remove-Vetor, Remove-Vetor-Ordenado e as complexidades enunciadas.

## Achados matemáticos

- [ ] **estrutras-elementares/sequenciais/vetores-dinamicos.tex:56** (com l.8) —
  [imprecisão] `$S \gets \RealocaVetor{$S$}$` só tem efeito para quem chama se $S$ for
  passado por referência. A l.8 trata $S$ como ponteiro, enquanto os algoritmos o tratam
  como registro com `len` e `num_elem`. Pendência que vem da revisão anterior.
  Correção: uma frase de convenção.
  Afeta: nenhum. O Push de pilha.tex:33 testa overflow antes e nunca realoca.
- [ ] **estrutras-elementares/sequenciais/vetores-dinamicos.tex:108** — [imprecisão] Em
  vetores ordenados, a busca "em vez de retornar $-1$" devolve o índice que o elemento
  ocuparia. Isso contraria o contrato de Busca (intro.tex:38–39) e não distingue chave
  presente de ausente: com $S = [10, 20]$, buscar 15 e buscar 20 devolvem os dois o índice 1.
  Correção: uma frase dizendo que essa variante devolve a posição e que quem chama confirma
  a presença testando $i < S.\NumElem$ e $S[i].\Chave = k$.
  Afeta: nenhum.
- [ ] **estrutras-elementares/sequenciais/vetores-dinamicos.tex:136–137** — [notação]
  Máximo e mínimo "retornam o ponteiro para o último e o primeiro elemento", mas
  intro.tex:23 diz agora que, num vetor, a referência é um índice. As l.138–140 já tratam
  predecessor e sucessor por índice. O caso do vetor vazio também não está coberto
  (pendência anterior).
  Correção: "basta retornar os índices $S.\NumElem - 1$ e $0$, respectivamente, ou $\nil$
  quando o vetor é vazio".
  Afeta: nenhum.
- [ ] **estrutras-elementares/sequenciais/vetores-dinamicos.tex:29** (também l.39 e
  l.140) — [notação] Busca-Vetor devolve $-1$ quando não acha a chave, mas predecessor e
  sucessor devolvem $\nil$ (l.140), e intro.tex:39 define a Busca com $\nil$. São dois
  símbolos para a mesma referência nula no mesmo arquivo.
  Correção: uma frase dizendo que, em vetores, $\nil$ é representado por $-1$, que não é
  índice válido. Assim o pseudocódigo e a l.108 ficam como estão.
  Afeta: nenhum.
- [ ] **estrutras-elementares/sequenciais/vetores-dinamicos.tex:75** — [notação]
  `$S.\Len * 2$` usa `*` como multiplicação, mas as l.12 e 63 usam `*` como desreferência,
  e a l.80 escreve a mesma conta com `\cdot`.
  Correção: `$2\,S.\Len$` ou `$S.\Len \cdot 2$`.
  Afeta: nenhum.

## Descartados pela batida

- **l.75 (com $S.\Len = 0$, Realoca-Vetor aloca 0 posições):** minúcia nova; a criação do
  vetor nem aparece no texto.
- **l.44/63 ($x$ é ponteiro e a inserção copia `*x`):** $x$ ainda não é membro, então a
  convenção de intro.tex:28 não se aplica. Copiar o objeto para o vetor é a própria
  inserção.
- **l.86/115 (remoções e inserções invalidam índices já obtidos):** é sugestão de
  apresentação. Em cada estado, o índice identifica o membro de forma única.

## Edições gramaticais revertidas

Nenhuma. Aplicada: "que ele suporta" → "que eles suportam" (l.16), em concordância com
"vetores".

## Língua (não editado)

Nenhum pendente.

## Decisões do autor

- Chamar $S[i]$ de "$i$-ésimo" com $i = 0$ é a convenção adotada. Não é erro.
- "ultimo" e "temp" sem acento no pseudocódigo são identificadores. Não é erro.
- Macros de `env.tex` ainda sem uso não são erro.
- Não é preciso explicitar a pré-condição de que $x$ aponta para dentro do vetor nas
  remoções: é óbvia.
- A busca binária será apresentada num capítulo posterior. Não cobrar aqui.
