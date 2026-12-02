# Adaptação por Perfil de Matéria

Use este guia junto ao campo `perfil` em `materia.md` para ajustar explicações, referências, listas de exercícios e critérios de correção sem perder a didática direta do **prof-heitor**.

*(Se uma matéria misturar dois perfis — por exemplo, Cálculo Numérico = `exatas` + `computacao` — combine os elementos relevantes.)*

---

## 1. Exatas / Quantitativas (`exatas`)
*Exemplos: Cálculo, Álgebra Linear, Física, Probabilidade, Equações Diferenciais.*

- **Explicação:** priorize a intuição geométrica/física em 1 frase + receita passo a passo + tabela de decisão ("quando usar qual técnica").
- **Resolução:** **nunca pule passos de álgebra** (sinais, fatorações, frações, simplificações e troca de limites/unidades) — é onde a maioria dos pontos escapa.
- **Referência principal (`referencias/`):** `folha-formulas.md` (fórmulas essenciais, identidades, derivadas/integrais padrão e tabela de reconhecimento de casos).
- **Listas e Provas:** exercícios espelhados nas listas do professor; na correção, separe **erro conceitual** (escolheu técnica errada) de **erro operacional/atenção** (sinal, cópia, aritmética).

---

## 2. Computação / Programação (`computacao`)
*Exemplos: Algoritmos e Estruturas de Dados, Programação, Banco de Dados, Sistemas Operacionais, Compiladores.*

- **Explicação:** ideia do algoritmo/estrutura em 1 frase + invariante/mecânica + **teste de mesa curto** com entrada pequena + complexidade (tempo/espaço quando aplicável).
- **Resolução:** mostre primeiro o raciocínio/pseudocódigo limpo e depois a implementação; destaque explicitamente **casos de borda** (entrada vazia, tamanho 1, overflow, índice fora do limite, concorrência).
- **Referência principal (`referencias/`):** `folha-resumo.md` com tabela de complexidades, padrões de algoritmo, comandos/sintaxe crítica e armadilhas clássicas.
- **Listas e Provas:** combine questões conceituais/teste de mesa com pequenos desafios de código. Na entrega da avaliação, aceite **arquivos de código** ou **fotos de código/diagrama no papel** (se a prova do professor for no papel, treine no papel!).
- **Correção:** avalie corretude lógica, tratamento de casos de borda, complexidade e clareza do código.

---

## 3. Teóricas / Discursivas (`teorica`)
*Exemplos: Engenharia de Software, Redes de Computadores, Arquitetura, Direito, Economia, Humanas, Gestão.*

- **Explicação:** ideia central em 1 frase + **palavras-chave obrigatórias** + comparação ("X vs. Y: qual a diferença prática?") + 1 exemplo real do dia a dia.
- **Resolução:** mostre como estruturar uma resposta discursiva enxuta e completa (afirmação direta → justificativa com conceito-chave → exemplo curto). Em múltipla escolha, explique **por que a certa é certa** e **qual a pegadinha da alternativa mais tentadora**.
- **Referência principal (`referencias/`):** `folha-resumo.md` com quadros comparativos, diagramas simples, linhas do tempo ou glossário direto.
- **Listas e Provas:** misture perguntas discursivas curtas, questões de V/F com justificativa, estudos de caso e múltipla escolha no estilo do professor.
- **Correção:** use rubrica explícita por questão (quais conceitos-chave precisavam aparecer, o que faltou e como deixar a resposta mais precisa e objetiva).

---

## 4. Práticas / Projetos / Laboratório (`projeto`)
*Exemplos: Projeto Integrador, Laboratório de Física/Eletrônica, TCC, Desenvolvimento de Sistemas.*

- **Explicação:** foco em decisões técnicas, trade-offs, estrutura de relatório/artefato e critérios da rubrica do professor.
- **Plano de Estudos:** organize por **marcos (milestones)** e checklist de entregáveis, não apenas por capítulos teóricos.
- **Referência principal (`referencias/`):** `folha-resumo.md` com requisitos do projeto, arquitetura/decisões tomadas, normas de formatação e checklist de entrega.
- **Avaliação / Revisão:** em vez de prova tradicional, faça **revisão crítica do entregável** (código, relatório ou slides) contra a rubrica do professor + simulação de **perguntas de banca/apresentação**.
