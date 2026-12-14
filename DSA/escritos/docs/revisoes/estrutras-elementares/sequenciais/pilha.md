# Revisão — `estrutras-elementares/sequenciais/pilha.tex`

Levantamento feito em 2026-12-13. Números de linha referem-se ao `.tex` nessa
data e podem ter deslocado.

Estão corretos: a definição de LIFO, as assinaturas das chamadas a Insere-Vetor,
Remove-Vetor, Insere-Lista e Remove-Lista, os testes de overflow e underflow e a
atualização de `tail` quando a lista fica vazia. O teste de overflow impede a realocação,
então o Push com vetor custa $O(1)$ no pior caso.

## Achados matemáticos

- [ ] **estrutras-elementares/sequenciais/pilha.tex:63** — [notação] O Pop com lista
  termina com `\Retorna{$*x$}`, o que contraria a convenção de intro.tex:28–30 (variáveis
  que denotam membros guardam referências) e o Dequeue análogo (fila.tex:72, que devolve
  `$x$`). Remove-Lista não libera o nó, então devolver $x$ é válido. Já `$*x$` devolve uma
  cópia do registro com o campo `proximo` obsoleto, e o resultado de um Pop não pode ser
  empilhado de novo.
  Correção: `\Retorna{$x$}`. Se quiser, explicar na l.22 por que o Pop com vetor devolve o
  conteúdo: o índice deixa de ser válido depois da remoção.
  Afeta: nenhum.

O Push com vetor grava o objeto (via Insere-Vetor, `$S[i] \gets *x$`), enquanto o
Enqueue com vetor grava a referência. Esse ponto está registrado em `fila.md` (fila.tex:37)
e pode exigir ajuste em pilha.tex:33.

## Descartados pela batida

- **l.15–19 (custo constante × realocação):** a revisão de 2026-10-09 deu o ponto como
  resolvido. O algoritmo mostrado não realoca, porque o teste de overflow impede, e por
  isso custa $O(1)$ no pior caso. Nada mudou desde então.
- **l.47–48 ("de forma a impossibilitar remoções eficientes"):** é decisão registrada do
  autor.

## Edições gramaticais revertidas

Nenhuma. Nenhuma edição foi aplicada.

## Língua (não editado)

- [ ] **l.13.** "implementar pilhas: como vetores ou como listas encadeadas": "com vetores
  ou com listas" soa mais natural. A frase não está errada, então a escolha fica com o autor.

## Decisões do autor

- l.47–48: "de forma a impossibilitar remoções eficientes" se refere ao pop com o topo no
  final da lista. Fica como está.
