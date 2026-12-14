# Revisão — `estrutras-elementares/sequenciais/intro.tex`

Levantamento feito em 2026-12-13. Números de linha referem-se ao `.tex` nessa
data e podem ter deslocado.

Estão corretas as definições de conjunto dinâmico, chave e referência e a especificação
das sete operações. Com chaves distintas, Predecessor e Sucessor ficam bem definidos, e
o caso do membro mínimo ou máximo está tratado.

## Achados matemáticos

- [ ] **estrutras-elementares/sequenciais/intro.tex:49** — [lacuna] A composição
  Remove($S$, Busca($S, k$)) só está bem definida quando $k$ é chave de algum membro de
  $S$. Se não for, Busca devolve $\nil$, e Remove($S$, $\nil$) não está especificado.
  Correção: "A remoção a partir de uma chave $k$ presente em $S$ é, então, a
  composição…". A l.44 já exige, com "o membro referenciado por $x$", que $x$ referencie
  um membro.
  Afeta: nenhum. Pilha e fila chamam Remove com referências válidas.
- [ ] **estrutras-elementares/sequenciais/intro.tex:41** — [imprecisão] O argumento $x$
  de Insere não cabe na definição de referência das l.21–23, que vale só para membros de
  $S$; num vetor, a referência é um índice. Antes da inserção, o objeto não é membro, e
  Insere-Vetor de fato recebe um ponteiro e copia `*x` (vetores-dinamicos.tex:44, :63).
  Correção: "Insere em $S$ o objeto apontado por $x$, ainda não membro de $S$, cuja
  chave…".
  Afeta: nenhum. Insere-Vetor e Insere-Lista ficam coerentes com a nova redação.

A especificação de Busca (l.38–39) devolve uma referência ao membro com a chave $k$, mas
Busca-Lista (linked-list.tex:35–49) devolve o predecessor. O texto da lista admite isso,
mas a intro não abre exceção. Uma frase admitindo que algumas implementações devolvem
uma referência à posição anterior, ou recebem argumentos extras de posição (como Insere-Vetor
e Insere-Lista), resolveria.

## Descartados pela batida

- **l.7 (definição de dicionário vazia diante de "quase todo conjunto" na l.36):**
  "dinâmico" já implica inserção e remoção, o que equivale à definição do CLRS; a l.36 não
  é definição.
- **l.23 (qual índice representa $\nil$ num vetor):** vetores-dinamicos.tex:28–29 diz que
  é $-1$. O ponto ficou registrado lá.
- **l.21 (índices invalidados por deslocamentos):** a referência identifica o membro no
  estado atual. É minúcia de apresentação.
- **l.33 ("resgata um valor, membro ou estatística"):** as l.26–27 identificam o membro com
  a sua referência.

## Edições gramaticais revertidas

Nenhuma. Aplicadas: "algoritmo que o manipula" → "que os manipula" (l.5) e dois-pontos antes
da lista de operações de ordem (l.54).

## Língua (não editado)

- [ ] **l.10.** "Os elementos de um conjunto de dados são, geralmente, um registro":
  sujeito no plural e predicativo no singular. A leitura distributiva é defensável;
  "são, geralmente, registros" seria mais direto.

## Decisões do autor

- Conjuntos dinâmicos são tratados como coleções de chaves distintas.
- As operações recebem e devolvem referências (índice em vetor, ponteiro em estrutura
  encadeada); só Busca recebe uma chave; $\nil$ é a referência nula.
