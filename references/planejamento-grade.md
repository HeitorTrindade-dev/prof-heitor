# Planejamento Estratégico de Grade e Gestão de Matriz Curricular

Use este guia no **Workflow 10** do `SKILL.md` para cadastrar matrizes curriculares, processar extratos/históricos escolares e conduzir o planejamento estratégico de grade de forma **100% genérica** (qualquer curso ou universidade).

---

## 1. Extração e Normalização (Matriz + Histórico)

### Ao receber Matriz Curricular / PPC / Fluxograma
Aceite **PDF, imagem/print, texto colado ou planilha** e extraia:
- **Estrutura por período:** código, nome da disciplina, carga horária (CH) e/ou créditos, pré-requisitos e correquisitos.
- **Regras da instituição:** oferta anual (semestres pares/ímpares) vs. oferta todo semestre, mínimo/máximo de créditos por período, prioridade de matrícula para pendências, regras de reprovação/trancamento e fórmula do CR/IRA.
- **Requisitos de integralização além das obrigatórias:** optativas específicas (com eventuais travas de período), optativas complementares/eletivas, atividades de extensão / horas complementares (com modalidades e limites), estágio obrigatório e TCC.
- Se alguma regra não estiver explícita no documento (ex.: oferta par/ímpar ou limite de créditos), **pergunte em 1–2 linhas** em vez de adivinhar.

### Ao receber Extrato / Histórico Escolar
Sempre que o estudante enviar um novo extrato ou encerrar um semestre:
1. **Cruze cada disciplina** com `matriz-curricular.md` (atento a equivalências ou mudanças de código) e atualize o status: `aprovada`, `pendente` (reprovada ou não cursada de período anterior), `em-curso` ou `trancada`, registrando nota e semestre.
2. **Recalcule destravamentos automaticamente:** toda disciplina `bloqueada` cujos pré-requisitos estejam agora `aprovada` passa para `liberada`. Destaque claramente para o estudante o que acabou de ser destravado.
3. **Recalcule métricas:**
   - CH / créditos integralizados por bloco e percentual total (`%`);
   - CR / IRA acumulado (e evolução frente ao extrato anterior);
   - Saldo restante de optativas, extensão/horas complementares, estágio e TCC.
4. **Atualize o resumo** em `painel-geral.md` e registre uma linha no **Histórico de Atualizações (Extratos)** de `matriz-curricular.md`.

---

## 2. Análise de Caminho Crítico (Efeito Dominó)

Antes de sugerir qualquer grade, monte mentalmente (ou em tabela curta) o **grafo de pré-requisitos** das matérias `pendente` e `liberada`:

1. **Profundidade de cadeia (efeito dominó):** conte quantos níveis de disciplinas futuras dependem direta ou indiretamente daquela matéria (ex.: `A → B → C → D` tem profundidade 3).
2. **Multiplicador de oferta anual (par/ímpar):** quando a instituição oferta a disciplina apenas **1 vez por ano** (só em semestres ímpares ou só em pares), atrasar ou reprovar nela custa **1 ano inteiro** na formatura. Dê prioridade máxima a pendências e disciplinas do caminho crítico com oferta anual.
3. **Identifique matérias "folha":** disciplinas que **não travam nenhuma outra matéria** (ou só travam algo muito distante). Elas são flexíveis: podem esperar sem atrasar a formatura ou entrar como ajuste fino de carga.
4. **Respeite correquisitos:** se `B` exige `A` como correquisito, só libere `B` junto com `A` (ou se `A` já estiver `aprovada`).

---

## 3. Equilíbrio de Peso Real

Não monte a grade olhando apenas o número de créditos no papel — avalie o **peso real** para aquele estudante:

1. **Leia o histórico recente:**
   - Em quais áreas foi bem (ex.: programação/prática vs. cálculo/física vs. teóricas)?
   - Onde apertou ou houve reprovação/trancamento?
   - Com quantas matérias ou horas semanais rendeu melhor nos últimos semestres?
2. **Classifique as candidatas por desgaste real:**
   - **Pesada:** alta carga de exercícios/provas, área em que o estudante teve dificuldade recente, ou matéria crítica com histórico de alto índice de reprovação.
   - **Média:** demanda constante, mas previsível ou em área de domínio do estudante.
   - **Leve / Coringa:** obrigatória sem pré-requisito de períodos futuros, optativa tranquila ou disciplina com baixa cobrança de prova.
3. **Artimanha dos coringas leves:**
   - Balanceie matérias pesadas com matérias leves/coringas para manter a semana respirável.
   - Quando o estudante tiver espaço na grade, puxar 1 ou 2 obrigatórias leves sem pré-requisito de períodos futuros **alivia semestres seguintes que naturalmente vêm lotados de matérias pesadas**.
   - Evite empilhar 3+ matérias pesadas da mesma área crítica no mesmo período sem avisar claramente o risco.

---

## 4. Cenários de Grade (2 a 3 Combos Práticos)

**Regra de ouro:** antes de bater o martelo, **pergunte o ritmo desejado** para o próximo semestre (ex.: rotina de trabalho/estágio, vontade de adiantar curso ou foco em recuperar base/CR).

Apresente **2 a 3 combos práticos** adaptados ao perfil, sempre mostrando para cada cenário: lista de matérias, total de CH/créditos, o que destrava, prós e riscos:

| Cenário | Quando indicar | Estratégia |
| :--- | :--- | :--- |
| **1. Equilibrado** *(padrão recomendado)* | Rotina normal ou conciliação com trabalho/projetos | Ataca todo o caminho crítico + pendências prioritárias, mesclando pesadas e médias dentro da carga em que o estudante rende bem. |
| **2. Ritmo Cheio / Acelerado** | Disponibilidade alta e bom ritmo recente | Caminho crítico completo + 1 ou 2 **coringas leves** (obrigatórias sem trava de períodos futuros ou optativas) para ganhar fôlego nos próximos semestres. |
| **3. Foco em Recuperação / CR** | Semestre anterior difícil, pendências acumuladas ou rotina muito apertada | Carga enxuta focada em limpar pendências críticas, reconstruir base e subir o CR/IRA com margem de segurança (adiando matérias "folha"). |

---

## 5. Checagem Opcional de Horários

Se o estudante enviar a grade de horários ofertados (PDF, print, tabela ou texto):
- Mapeie dia da semana, turno e faixa de horário de cada turma candidata.
- **Detecte choques automaticamente** e aponte exatamente quais disciplinas colidem.
- Sugira turmas alternativas da mesma disciplina ou a troca mais inteligente (mantendo o caminho crítico protegido e movendo matérias "folha" se necessário).
- Observe também **qualidade de rotina** (ex.: janelas enormes no meio do dia ou 4 provas pesadas concentradas em dias seguidos).

---

## 6. Impacto no CR e Alertas Silenciosos

### Estimativa Simples de Impacto no CR / IRA
Quando houver CR atual e CH/créditos cursados registrados, faça uma estimativa rápida e intuitiva para o combo escolhido (usando a fórmula da instituição — ponderada por CH/créditos ou simples):
- **Cenário conservador** (ex.: média ~6,5 no semestre) → CR estimado;
- **Cenário realista/bom** (ex.: média ~8,0 no semestre) → CR estimado;
- **Cenário forte** (ex.: média ~9,0 no semestre) → CR estimado.

Isso ajuda o estudante a visualizar o ganho real de fazer uma grade sustentável com notas altas em vez de lotar a grade e derrubar o CR.

### Alertas Silenciosos (Gargalos que Atrasam Formatura)
Ao final da análise (de forma objetiva e sem alarmismo), verifique e sinalize qualquer um destes pontos:
- **Extensão / Horas Complementares:** saldo zerado ou muito abaixo do `%` já concluído do curso (ex.: passou de 40% do curso com `0h` registradas).
- **Optativas paradas:** saldo alto de optativas específicas ou eletivas sem plano (especialmente se houver trava de período ou pouca oferta por semestre).
- **Pendências antigas:** reprovações de períodos iniciais que continuam abertas e podem travar estágio, TCC ou limite de tempo de integralização.
- **Limites da instituição:** risco de ficar abaixo do mínimo ou acima do máximo de créditos/CH permitidos na matrícula.

---

## 7. Ponte com a Execução do Semestre

Assim que o estudante aprovar um dos cenários:
1. Ofereça criar automaticamente o **novo semestre** (`Workflow 1`) e todas as **fichas das matérias escolhidas** (`Workflow 2`), já preenchendo código, carga horária e o que constar na matriz.
2. Atualize o status das disciplinas escolhidas para `em-curso` em `matriz-curricular.md` e atualize o resumo em `painel-geral.md`.
3. Sincronize com o GitHub (`Workflow 9`).
