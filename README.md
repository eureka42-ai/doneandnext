![Eureka42](assets/eureka42-horizontal-claro.svg#gh-light-mode-only)
![Eureka42](assets/eureka42-horizontal-escuro.svg#gh-dark-mode-only)

# Doneandnext by eureka42

![Lobinho, o mascote da Eureka42](.claude-plugin/icon.svg)

**Nunca mais perca o fio da meada de um projeto.** O Doneandnext é um plugin para o [Claude Code](https://code.claude.com). Ele mantém no seu projeto um arquivo, o `DONEANDNEXT.md`, com a ideia, tudo o que já foi feito e o que vem a seguir. Quando você abre o Claude de novo naquela pasta, ele lê o arquivo e continua exatamente de onde parou.

---

## Para que serve

Quem trabalha com o Claude Code conhece o problema. Você fecha a sessão, volta no dia seguinte (ou em outro computador) e o Claude não lembra de nada. É preciso explicar de novo o projeto, o que já foi feito, o que deu errado e o que falta.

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

## Como instalar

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

Para conferir se está ativo, rode no terminal:

```
claude plugin list
```

Deve aparecer `doneandnext@eureka42` com `Status: ✔ enabled`.

## Como usar

**Na primeira vez em um projeto**, abra o Claude Code na pasta e digite:

```
/doneandnext:save
```

Você também pode só escrever "salvar progresso". O Claude estuda o projeto inteiro e cria o `DONEANDNEXT.md`. Para isso, ele lê o README, os arquivos de configuração, o histórico do git, os ramos, as versões, os pull requests, os deploys, as tarefas pendentes anotadas no código e a própria conversa.

**Depois disso, não precisa fazer nada.** Trabalhe normalmente:

- toda resposta em que o Claude mudar o projeto termina com "✅ Done and Next salvou o progresso";
- respostas que não mudam nada não salvam, para não gastar à toa;
- ao abrir o Claude na pasta outro dia, ele já começa sabendo onde parou.

**Dica:** faça commit do `DONEANDNEXT.md` se quiser que a equipe, ou você em outro computador, continue do mesmo ponto.

## Exemplo do arquivo

```markdown
# DONEANDNEXT — Loja Virtual

> Atualizado: 2026-12-18 15:40 · Ramo: main · Último commit: 4ca8389 "Adiciona carrinho"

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

## Comandos úteis

| O que fazer | Comando |
|---|---|
| Salvar ou refazer o arquivo na hora | `/doneandnext:save` |
| Usar o Claude sem salvamento automático nesta sessão | abrir com `DONEANDNEXT_OFF=1 claude` |
| Atualizar para a versão mais nova (no terminal) | `claude plugin marketplace update eureka42` e depois `claude plugin update doneandnext@eureka42` |
| Desinstalar (no terminal) | `claude plugin uninstall doneandnext@eureka42` |

## Bom saber

- **O salvamento automático só funciona em pastas com git.** O plugin usa o git para perceber o que mudou. Em pastas sem git, use `/doneandnext:save` quando quiser salvar.
- Em qualquer projeto com git onde o Claude mudar arquivos, o plugin cria o `DONEANDNEXT.md`. Se não quiser isso num projeto, abra o Claude com `DONEANDNEXT_OFF=1 claude`.
- Cada salvamento automático gasta um pouco mais de tempo e de uso do Claude, porque ele atualiza o arquivo antes de terminar.
- O arquivo é escrito no idioma em que você conversa com o Claude.

## Privacidade: o que o plugin executa, grava e envia

Tudo roda no seu computador. O plugin **não envia nada pela internet e não coleta dados**.

- **Ao abrir uma sessão** (`hooks/resume.sh`): se o projeto tem um `DONEANDNEXT.md`, o plugin entrega o conteúdo ao Claude e roda `git log` para listar os commits feitos depois do último salvamento. Só lê, não muda nada.
- **Ao fim de cada resposta** (`hooks/autosave.sh`): em projetos com git, roda `git rev-parse`, `git status` e `git diff` para tirar uma "impressão digital" do trabalho e guarda essa marca em `.git/doneandnext-fingerprint`. Se o projeto mudou desde o último salvamento, pede ao Claude que atualize o `DONEANDNEXT.md`. Num projeto com git onde o Claude muda arquivos, isso cria o `DONEANDNEXT.md` na raiz. Pastas sem git são ignoradas.
- **Comando `save`**: o Claude lê os arquivos do projeto e roda comandos do git que só leem. Se o GitHub CLI (`gh`) estiver instalado e com login, ele também consulta pull requests, versões publicadas e execuções de testes automáticos. Depois escreve o `DONEANDNEXT.md`. Ele é instruído a nunca copiar senhas ou chaves para o arquivo e a nunca fazer commit dele sem você pedir.

---

Feito pela [Eureka42](https://github.com/eureka42-ai) · Licença: [MIT](LICENSE)
