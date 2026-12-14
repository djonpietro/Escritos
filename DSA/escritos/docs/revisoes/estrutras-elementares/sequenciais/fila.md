# Revisão — `estrutras-elementares/sequenciais/fila.tex`

Levantamento feito em 2026-12-13. Números de linha referem-se ao `.tex` nessa
data e podem ter deslocado.

Estão corretos: a invariante da fila circular ($r \equiv f + \texttt{num\_elem} - 1
\pmod n$, preservada por Enqueue e Dequeue), os testes de overflow e underflow antes de
qualquer modificação, a aritmética modular na volta pelo fim do vetor e, com lista
encadeada, os casos de fila vazia e de um único elemento. Todas as operações são $O(1)$.

## Achados matemáticos

- [ ] **estrutras-elementares/sequenciais/fila.tex:63** — [imprecisão] O Enqueue com
  lista usa `$Q.\Tail$` como antecessor. Com a fila vazia, isso só funciona se `tail`
  referenciar a sentinela, e o texto nunca diz isso. Remove-Lista (linked-list.tex:84–85)
  deixa `tail` na sentinela ao esvaziar a lista, mas a inicialização não está escrita, e
  "`tail` referencia o último elemento" (linked-list.tex:7) fica ambíguo com a lista vazia.
  Correção: declarar em linked-list.tex:6–11 que, na lista vazia, `tail` referencia a
  sentinela.
  Afeta: linked-list.tex:6–11.
- [ ] **estrutras-elementares/sequenciais/fila.tex:37** — [notação] O Enqueue com vetor
  grava a referência (`$Q[Q.r] \gets x$`). Já Insere-Vetor (vetores-dinamicos.tex:63,
  `$S[i] \gets *x$`) e o Push com vetor (pilha.tex:33, via Insere-Vetor) gravam o objeto.
  Resultado: a fila com vetor guarda referências e a pilha guarda membros. A troca de `*x`
  por `x` foi feita só na fila e segue intro.tex:28–30.
  Correção: decidir, para o capítulo inteiro, se o vetor guarda os objetos ou referências a
  eles, e ajustar Insere-Vetor e a pilha (ou a fila) de acordo.
  Afeta: vetores-dinamicos.tex:44 e :63, pilha.tex:33.
- [ ] **estrutras-elementares/sequenciais/fila.tex:70** — [notação] O Dequeue com lista
  devolve a referência ao nó (`\Retorna{$x$}`), mas o Pop análogo devolve o conteúdo
  (pilha.tex:63, `\Retorna{$*x$}`).
  Correção: fazer o Pop retornar `$x$`.
  Afeta: pilha.tex:63.
- [ ] **estrutras-elementares/sequenciais/fila.tex:18–27** — [apresentação] O texto
  descreve a fila circular só com $f$ e $r$, mas o algoritmo depende de `num_elem`
  (l.33, 42) e não diz por quê. Com $f$ e $r$ apenas, as filas vazia e cheia têm o mesmo
  estado: $f = (r+1) \bmod n$.
  Correção: uma frase depois da l.27 dizendo que o número de elementos (`num_elem`, já um
  atributo dos vetores) distingue a fila vazia da cheia, e que $n$ é `Q.len`.
- [ ] **estrutras-elementares/sequenciais/fila.tex:33–35** — [apresentação] A fila circular
  levanta overflow quando enche, mas vetores-dinamicos.tex:20 presume que os vetores são
  dinâmicos, e o texto não comenta a diferença. A fila não chama Realoca-Vetor, e nem
  poderia como ele está: Realoca-Vetor copia as posições $0..\texttt{num\_elem}-1$ e
  embaralharia a fila quando $r < f$.
  Correção: dizer que a fila circular tem capacidade fixa. Se quiser, mencionar que, para
  realocar, seria preciso copiar na ordem $Q[f], Q[(f+1) \bmod n], \dots$.
  Afeta: a mesma tensão existe na pilha (pilha.tex:30–31).
- [ ] **estrutras-elementares/sequenciais/fila.tex:16** — [apresentação] "O mesmo valeria
  caso as remoções fossem no início" pode ser lido como "toda inserção implicaria…". Nesse
  cenário, porém, quem desloca os elementos é a remoção.
  Correção: "Simetricamente, se as remoções fossem no início, toda remoção implicaria
  deslocar os elementos restantes."

## Descartados pela batida

Nenhum. A batida ajustou dois achados: na l.18–27, basta citar `num_elem` e `len`, que já
são atributos dos vetores, sem discutir a variante que sacrifica uma posição; na l.33–35,
a correção mínima é declarar a capacidade fixa.

## Edições gramaticais revertidas

Nenhuma. Aplicada: "implicaria na movimentação" → "implicaria a movimentação" (l.15).

## Língua (não editado)

- [ ] **l.19.** "é fazendo com que a fila seja circular": a construção é coloquial; "é
  tornar a fila circular" leria melhor. A frase não está errada, então a escolha fica com o
  autor.
- [ ] **l.6.** "assim como filas de atendimento": "assim como em filas de atendimento" leria
  melhor. A escolha fica com o autor.

## Decisões do autor

- A ordem do Enqueue (r avança e depois grava) está descrita na l.24.
- "r aponta para o último inserido" não contradiz $f = r$ com um elemento: nesse caso o
  primeiro também é o último.
- Não é preciso dizer que `num_elem` $= 0$ com a fila vazia: isso decorre da definição do
  contador.
