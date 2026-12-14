# Revisão — `estrutras-elementares/sequenciais/linked-list.tex`

Levantamento feito em 2026-12-13. Números de linha referem-se ao `.tex` nessa
data e podem ter deslocado.

Estão corretos os seis algoritmos (Busca, Insere e Remove nas versões simples, dupla e
circular), inclusive nos casos de borda: lista vazia, chave no primeiro e no último nó,
chave ausente, remoção do `tail` e proteção da sentinela. Também estão corretas as
complexidades e a comparação com vetores (l.20–27).

## Achados matemáticos

- [ ] **estrutras-elementares/sequenciais/linked-list.tex:6–11** — [lacuna] O texto não
  diz qual é o estado da lista vazia nas versões simples e dupla. A frase "`tail`
  referencia o último" (l.7) não cobre esse caso. Com sentinela, a lista vazia precisa de
  $L.\Tail = L.\Head$; sem isso, o primeiro Enqueue da fila
  (`Insere-Lista($Q$, $Q.\Tail$, $x$)`) acessa um campo de $\nil$. Remove-Lista
  (l.84–85) já deixa `tail` na sentinela ao esvaziar a lista, mas a inicialização não está
  escrita. Só a versão circular descreve a lista vazia (l.153).
  Correção: depois da l.11, "Inicialmente, $L.\Head$ referencia a sentinela,
  $L.\Head.\Prox = \nil$, $L.\Tail = L.\Head$ e $L.\NumElem = 0$; assim, `tail`
  referencia o último nó, que é a própria sentinela quando a lista está vazia." O mesmo
  vale para a lista dupla, com a sentinela tendo `anterior` $= \nil$.
  Afeta: fila.tex:63, que fica correta com a convenção e não precisa mudar.
- [ ] **estrutras-elementares/sequenciais/linked-list.tex:145–146** — [imprecisão] A versão
  circular usa o atributo $L.\Tail$, mas Insere-Lista-DC (l.182–190) e Remove-Lista-DC
  (l.192–202) nunca o atualizam, e ele fica desatualizado. Além disso, com sentinela, o
  último nó aponta para a sentinela, e não "para o primeiro". Este achado incorpora a
  pendência anterior sobre as l.146–157.
  Correção: dizer que, na circular com sentinela, não se guarda `tail`, porque o último nó
  é $L.\Head.\Ant$ e $L.\Head.\Ant.\Prox = L.\Head$. Reescrever as l.145–146 nessa linha.
  Afeta: nenhum.
- [ ] **estrutras-elementares/sequenciais/linked-list.tex:16** — [imprecisão] "é possível
  realizar inserções e remoções de um dado membro em tempo constante" não vale para a lista
  simplesmente encadeada com o Remove da intro (intro.tex:44), que recebe o próprio membro.
  Nesse caso, achar o predecessor custa $O(n)$, como dizem pilha.tex:47–48 e fila.tex:55–57.
  Correção: "…em tempo constante, desde que se disponha da referência ao nó adjacente
  envolvido (na lista simples, o predecessor; na dupla, o próprio membro)…".
  Afeta: nenhum.
- [ ] **estrutras-elementares/sequenciais/linked-list.tex:43** (também l.102 e l.167) —
  [imprecisão] As condições dos laços pressupõem que o **e** é avaliado em curto-circuito,
  mas o livro não declara essa convenção. Na l.43, sem curto-circuito, avalia-se
  $w.\Prox.\Chave$ com $w.\Prox = \nil$. Na l.102 acontece o mesmo com $w.\Chave$. Na l.167,
  lê-se a chave da sentinela, que "não possui chave válida".
  Correção: declarar uma vez, na intro do capítulo ou antes do primeiro algoritmo, que **e**
  e **ou** são avaliados em curto-circuito.
  Afeta: Busca-Vetor (vetores-dinamicos.tex:35) também depende disso.

## Descartados pela batida

- **l.35–36 ("membro anterior" quando o anterior é a sentinela):** a l.11 chama o sucessor
  da sentinela de "primeiro membro efetivo", o que já distingue os dois casos. É minúcia.

## Edições gramaticais revertidas

Nenhuma. Aplicadas: "continua sendo realizado" → "realizada" (l.27), "cuja a chave" →
"cuja chave" (l.35) e "referencia" → "referência" (l.36).

## Língua (não editado)

Nenhum pendente.

## Decisões do autor

- Na l.8, a frase "`head` aponta para o primeiro elemento" descreve a versão básica, antes
  da sentinela. Não é contradição.
- Busca-Lista começar em `L.head` e Busca-Lista-D começar em `L.head.proximo` é coerente:
  a primeira devolve o predecessor, a segunda devolve o próprio nó.
