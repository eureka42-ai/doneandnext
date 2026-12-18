# Doneandnext by eureka42

![Lobinho, the eureka42 mascot](.claude-plugin/icon.svg)

**Never lose the thread of a project again.** Doneandnext is a plugin for [Claude Code](https://code.claude.com) that keeps one file in your project, `DONEANDNEXT.md`, with the idea, everything already done and what comes next. When you open Claude in that folder again, it reads the file and picks up exactly where it stopped.

[Português](#português) · [English](#english)

---

## Português

### Para que serve

Quem trabalha com o Claude Code conhece o problema: você fecha a sessão, volta no dia seguinte (ou em outro computador) e o Claude não lembra de nada. É preciso explicar de novo o projeto, o que já foi feito, o que deu errado e o que falta.

O Doneandnext resolve isso sozinho:

1. **Guarda o estado do projeto.** Ele mantém na raiz do projeto um arquivo `DONEANDNEXT.md` com:
   - onde o trabalho parou;
   - os próximos passos, em ordem;
   - a ideia do projeto e para quem ele serve;
   - as tecnologias, as pastas e os comandos para rodar, testar e publicar;
   - tudo o que já foi feito, por data, com commits, merges, versões e pull requests;
   - os deploys: onde, como, endereço e quando foi o último;
   - as decisões tomadas e o motivo de cada uma;
   - os problemas conhecidos e os cuidados para a próxima sessão.
2. **Salva sozinho.** Sempre que o Claude muda alguma coisa no projeto, ele atualiza o arquivo antes de terminar a resposta e avisa com a linha:
   > ✅ Done and Next salvou o progresso
3. **Continua de onde parou.** Ao abrir o Claude Code na pasta, o plugin entrega o arquivo ao Claude. Ele resume onde o projeto está e começa pelo primeiro próximo passo. Se alguém fez commits depois do último salvamento, o Claude recebe um aviso com a lista deles.

### Como instalar

Você precisa ter o [Claude Code](https://code.claude.com) instalado.

**Jeito 1, dentro do Claude Code** (o mais simples). Abra o Claude Code e digite, um de cada vez:

```
/plugin marketplace add eureka42-ai/doneandnext
/plugin install doneandnext@eureka42
```

**Jeito 2, pelo terminal:**

```
claude plugin marketplace add eureka42-ai/doneandnext
claude plugin install doneandnext@eureka42
```

Depois de instalar, **feche e abra o Claude Code de novo**. O plugin só passa a valer nas sessões novas.

Para conferir se está ativo:

```
claude plugin list
```

Deve aparecer `doneandnext@eureka42` com `Status: ✔ enabled`.

### Como usar

**Na primeira vez em um projeto**, abra o Claude Code na pasta e digite:

```
/doneandnext:save
```

Você também pode só escrever "salvar progresso". O Claude estuda o projeto inteiro e cria o `DONEANDNEXT.md`. Para isso, ele lê o README, os arquivos de configuração, o histórico do git, os ramos, as versões, os pull requests, os deploys, os TODOs e a própria conversa.

**Depois disso, não precisa fazer nada.** Trabalhe normalmente:

- toda resposta em que o Claude mudar o projeto termina com "✅ Done and Next salvou o progresso";
- respostas que não mudam nada não salvam, para não gastar à toa;
- ao abrir o Claude na pasta outro dia, ele já começa sabendo onde parou.

**Dica:** faça commit do `DONEANDNEXT.md` se quiser que a equipe, ou você em outro computador, continue do mesmo ponto.

### Exemplo do arquivo

```markdown
# DONEANDNEXT — Loja Virtual

> Atualizado: 2026-12-18 15:40 · Branch: main · Último commit: 4ca8389 "Adiciona carrinho"

## Onde paramos
O carrinho de compras funciona e foi publicado. O cálculo de frete começou, mas está pela metade
em `src/frete.ts` (ainda não está no git).

## Próximos passos
1. **Terminar o cálculo de frete** — completar `calcularFrete()` em `src/frete.ts` e testar com `npm test`.
2. **Publicar** — `npm run deploy` (Cloudflare), conferir em https://loja.exemplo.com.

## Deploys
| Onde | Como | Endereço | Último deploy | Situação |
|---|---|---|---|---|
| Cloudflare | `npm run deploy` | https://loja.exemplo.com | 2026-12-18 | no ar |
...
```

### Comandos úteis

| O que fazer | Comando |
|---|---|
| Salvar ou refazer o arquivo na hora | `/doneandnext:save` |
| Usar o Claude sem salvamento automático nesta sessão | abrir com `DONEANDNEXT_OFF=1 claude` |
| Atualizar para a versão mais nova (no terminal) | `claude plugin marketplace update eureka42` e depois `claude plugin update doneandnext@eureka42` |
| Desinstalar (no terminal) | `claude plugin uninstall doneandnext@eureka42` |

### Bom saber

- **O salvamento automático só funciona em pastas com git.** O plugin usa o git para perceber o que mudou. Em pastas sem git, use `/doneandnext:save` quando quiser salvar.
- Em qualquer projeto com git onde o Claude mudar arquivos, o plugin cria o `DONEANDNEXT.md`. Se não quiser isso num projeto, use `DONEANDNEXT_OFF=1 claude`.
- Cada salvamento automático gasta um pouco mais de tempo e de uso do Claude, porque ele atualiza o arquivo antes de terminar.
- O arquivo é escrito no idioma em que você conversa com o Claude.

### Privacidade e segurança

Tudo roda no seu computador. O plugin **não envia nada pela internet e não coleta dados**. Detalhes técnicos em [What it runs, writes and sends](#what-it-runs-writes-and-sends).

---

## English

### What it is for

Anyone who uses Claude Code knows the problem: you close the session, come back the next day (or on another computer) and Claude remembers nothing. You have to explain the project again: what was done, what went wrong, what is left.

Doneandnext fixes that on its own:

1. **It keeps the project state.** It maintains a `DONEANDNEXT.md` at the project root with:
   - where the work stopped;
   - the next steps, in order;
   - the idea of the project and who it is for;
   - the stack, folders and the commands to run, test and deploy;
   - everything already done, by date, with commits, merges, releases and pull requests;
   - deploys: where, how, URL and when the last one happened;
   - decisions taken and why;
   - known problems and notes for the next session.
2. **It saves automatically.** Whenever Claude changes something in the project, it updates the file before finishing its reply and says so with the line:
   > ✅ Done and Next salvou o progresso
3. **It resumes where you stopped.** When you open Claude Code in the folder, the plugin hands the file to Claude, which summarizes where the project stands and starts with the first next step. If someone committed after the last save, Claude gets a warning listing those commits.

### Install

You need [Claude Code](https://code.claude.com) installed.

**Option 1, inside Claude Code** (simplest). Open Claude Code and type, one at a time:

```
/plugin marketplace add eureka42-ai/doneandnext
/plugin install doneandnext@eureka42
```

**Option 2, from the terminal:**

```
claude plugin marketplace add eureka42-ai/doneandnext
claude plugin install doneandnext@eureka42
```

After installing, **close and reopen Claude Code**. The plugin only applies to new sessions.

To check that it is active:

```
claude plugin list
```

You should see `doneandnext@eureka42` with `Status: ✔ enabled`.

### Use

**The first time in a project**, open Claude Code in the folder and type:

```
/doneandnext:save
```

You can also just say "save progress". Claude studies the whole project and creates `DONEANDNEXT.md`. It reads the README, config files, git history, branches, tags, pull requests, deploys, TODOs and the conversation itself.

**After that, you do nothing.** Just work:

- every reply where Claude changed the project ends with "✅ Done and Next salvou o progresso";
- replies that change nothing do not save, so nothing is wasted;
- when you open Claude in the folder another day, it already knows where it stopped.

**Tip:** commit `DONEANDNEXT.md` if you want your team, or yourself on another computer, to continue from the same point.

### Handy commands

| To do this | Command |
|---|---|
| Save or rebuild the file now | `/doneandnext:save` |
| Use Claude without autosave for one session | start it with `DONEANDNEXT_OFF=1 claude` |
| Update to the newest version (terminal) | `claude plugin marketplace update eureka42`, then `claude plugin update doneandnext@eureka42` |
| Uninstall (terminal) | `claude plugin uninstall doneandnext@eureka42` |

### Good to know

- **Autosave only works in git folders.** The plugin uses git to see what changed. In folders without git, run `/doneandnext:save` whenever you want to save.
- In any git project where Claude changes files, the plugin creates `DONEANDNEXT.md`. If you don't want that in a project, start Claude with `DONEANDNEXT_OFF=1 claude`.
- Each autosave costs a little extra time and Claude usage, because Claude updates the file before finishing.
- The file is written in the language you use with Claude.

### What it runs, writes and sends

Everything runs locally. The plugin **sends nothing over the network and collects no data**.

- **SessionStart hook** (`hooks/resume.sh`): if `DONEANDNEXT.md` exists in the project, prints it as context for Claude and runs `git log` to list commits made after the last save. Read-only.
- **Stop hook** (`hooks/autosave.sh`): in git projects, runs `git rev-parse`, `git status` and `git diff` to fingerprint the work, and stores that fingerprint in `.git/doneandnext-fingerprint`. If the project changed since the last save, it asks Claude to update `DONEANDNEXT.md`. In a git project where Claude changes files, this creates `DONEANDNEXT.md` at the project root. Folders without git are ignored.
- **`save` skill**: Claude reads project files and runs read-only `git` commands (and `gh` commands for PRs, releases and CI runs if the GitHub CLI is installed and logged in), then writes `DONEANDNEXT.md`. It is told never to copy secrets into the file and never to commit it unless you ask.

---

Made by [eureka42](https://github.com/eureka42-ai) · License: [MIT](LICENSE)
