# 🏆 MyAwards

✨ **Monte a sua própria premiação, do zero e de graça.** Seus amigos indicam e votam pelo celular, você apura num painel e, no dia da festa, apresenta os vencedores numa cerimônia de verdade, com envelopes, música, fotos e vídeos.

Serve para o que você quiser premiar: cinema, séries, música, jogos, livros, a família, a turma da escola, o escritório… As categorias, as regras, o nome, a marca e o ícone são seus.

⬇️ **[Baixar o MyAwards](https://github.com/thenauan/myawards/releases/latest/download/MyAwards.zip)**

> 🎬 **Quer ver antes de colocar no ar?** Descompacte o zip e dê dois cliques em `abrir-site.bat` (no Mac ou no Linux: no terminal, na pasta, `node scripts/serve.mjs 5501` e abra `http://localhost:5501`). Toque em **Abrir demonstração**: os dados são de exemplo e ficam só no seu navegador, então mexa à vontade.

## 🎟️ Para quem vota

- 🗳️ **Indicações:** cada um indica os favoritos de cada categoria, em ordem de preferência.
- ⭐ **Votação:** com os finalistas definidos, todo mundo vota em quem deve ganhar.
- 🎲 **Bolão:** aposte em quem vai levar e dispute o pódio de quem mais acertou.
- 🎬 **Cerimônia:** na festa, os vencedores são revelados ao vivo, categoria por categoria.

Para entrar, basta o e-mail e um PIN, sem criar conta. Funciona no celular e no computador, em português ou inglês. 📱💻

## 🎁 Para quem organiza

- 🧭 **Configuração inicial guiada:** na primeira vez que você entra no painel, um passo a passo pede o nome, a marca, o modelo de premiação (com categorias prontas) e as datas. Tudo pode ser mudado depois.
- 🧮 **Apuração automática:** voto preferencial ou mais citados nas indicações; mais votado ou ranking na votação. Empates ficam para você decidir.
- 🎨 **Identidade sua:** nome, marca, ícone, cores do tema, categorias e regras de cada uma.
- 📺 **Apresentação ao vivo:** telas da cerimônia com fotos, vídeos, música e narração. A voz pode ser gerada com IA, gravada pelo microfone ou enviada pronta.
- 📣 **Divulgação:** convite, abertura de cada fase, indicados, vencedores e o pódio do bolão em imagens prontas para os stories, além dos cartões dos envelopes para imprimir.
- 📴 **Funciona sem internet** no painel e na apresentação: só a votação precisa de conexão.
- 📲 **Instalável como app** no computador, no Android e no iPhone.
- 🪶 **Versão leve** para aparelhos mais simples, e 🌎 **português ou inglês** em cada aparelho.
- 💸 **De graça:** o site fica no GitHub Pages e os dados no Supabase, os dois no plano grátis.

## 🚀 Como colocar a sua premiação no ar

Leva uns 15 minutos. Você vai precisar de um computador (Windows, Mac ou Linux) e de duas contas grátis: **Supabase** (onde ficam os votos) e **GitHub** (onde fica o site).

### 1. Baixe e prepare
1. Baixe o **[MyAwards.zip](https://github.com/thenauan/myawards/releases/latest/download/MyAwards.zip)** e descompacte (no Windows: botão direito → **Extrair tudo**).
2. Instale o **[Node.js](https://nodejs.org)** (o botão da versão **LTS**; é só avançar até o fim) e o **[Git](https://git-scm.com/downloads)** (também é só avançar).

### 2. Pegue as duas chaves
O instalador vai pedir as duas; deixe as páginas abertas.
- 🗄️ **Supabase:** crie a conta em [supabase.com](https://supabase.com) e abra [Account → Access Tokens](https://supabase.com/dashboard/account/tokens). Clique em **Generate new token**, dê um nome qualquer e copie a chave (começa com `sbp_`).
- 🐙 **GitHub:** crie a conta em [github.com](https://github.com) e abra [github.com/settings/tokens/new](https://github.com/settings/tokens/new). Em *Note* escreva `instalador`; em *Expiration* escolha **7 days**; marque **repo** e **workflow**; clique em **Generate token** no fim da página e copie a chave (começa com `ghp_`).

### 3. Rode o instalador
Na pasta descompactada:
- **Windows:** dois cliques em `colocar-no-ar.bat`.
- **Mac:** dois cliques em `colocar-no-ar.command`. Se o Mac não deixar abrir: botão direito → **Abrir** → **Abrir**.
- **Linux:** abra o terminal na pasta e digite `sh colocar-no-ar.sh`.

Cole as chaves quando ele pedir (no Windows, clique com o botão direito na janela para colar) e aperte **Enter** nas perguntas para aceitar o padrão. Ele cria o banco, configura o login e publica o site. No fim, mostra:
- o **link do site**, para mandar aos convidados;
- o **link do painel**, que é só seu;
- o **código de administrador** (`XXXX-XXXX`). **Anote**: ele não chega por e-mail.

O site pode levar uns 2 minutos para abrir pela primeira vez.

### 4. Entre no painel
1. Abra o link do painel, digite o seu e-mail, escolha uma senha e toque em **Entrar**. O painel percebe que é a primeira vez e cria a sua conta.
2. Toque no link que chega no seu e-mail. O painel entra sozinho.
3. Digite o código de administrador.
4. Siga a configuração inicial: nome, marca, modelo e datas. Pronto! 🎉

As chaves ficam só na memória enquanto o instalador roda. Depois, se quiser, apague-as nas mesmas páginas onde foram criadas.

### 🔄 Atualizar para uma versão nova
Baixe o zip novo, descompacte e rode o `colocar-no-ar` de novo: ele atualiza o banco (sem apagar nada) e o site. O painel mostra uma vez o que mudou.

### 🧰 Sem o instalador (jeito manual)
<details><summary>Ver o passo a passo manual</summary>

1. **Supabase:** crie um projeto grátis em [supabase.com](https://supabase.com). No **SQL Editor**, clique em **New query**, cole todo o conteúdo de `supabase/instalar.sql` e clique em **Run** (se aparecer um aviso de "operações destrutivas", confirme: o arquivo não apaga dados). O resultado mostra o seu **código de administrador**: anote.
2. Em **Authentication → Sign In / Providers**, deixe só e-mail e senha, com **Confirm email** ligado.
3. Em **Authentication → URL Configuration**, ponha o link do site em **Site URL** (por exemplo, `https://seu-usuario.github.io/myawards/`) e o mesmo link com `**` no fim em **Redirect URLs**.
4. Em **Project Settings → API**, copie a *Project URL* e a chave *anon/publishable* para `web/js/config.js`. Essa chave pode ficar pública. **Nunca** coloque a chave `service_role` ou `secret` no site.
5. **Site:** o site é só a pasta `web/`. No GitHub, crie um repositório, envie os arquivos e, em **Settings → Pages**, escolha **GitHub Actions** como fonte. Sem GitHub, arraste a pasta `web` em [app.netlify.com/drop](https://app.netlify.com/drop), ou use o Cloudflare Pages ou a Vercel.

Perdeu o código de administrador? No SQL Editor: `select value from private.secrets where name = 'admin_code';`
</details>

### 🖥️ Extras no computador (opcional)
- **Painel como programa:** `instalar-app.bat` (Windows), `instalar-app.command` (Mac) ou `sh instalar-app.sh` (Linux) cria um atalho que abre o painel numa janela própria, com o nome e o ícone da sua premiação.
- **Testar sem publicar:** `abrir-site.bat` abre o site em `http://localhost:5501`.
- **Banco de filmes para as sugestões:** o app já traz um; para montar o da sua temporada, veja [dados/LEIA-ME.md](dados/LEIA-ME.md). Também dá para enviar planilhas pelo painel, em **Configurações → Dados**.

No painel, a aba **Ajuda** explica cada tela em detalhes.

## 🛡️ Segurança e privacidade

- **No GitHub (público):** só o código do site e o endereço do seu Supabase com a chave pública, que foi feita para ser pública: sem login e sem as regras do banco, ela não lê nada.
- **No Supabase (privado):** votantes, e-mails, PINs, votos, cópias de segurança, os dados da festa e os arquivos da apresentação. Só os administradores veem.
- **PIN:** guardado como hash; cinco erros bloqueiam por 10 minutos.
- **Admin:** toda conta, até a primeira, só vira administradora com o código que aparece no Supabase.
- **Nada é apagado** pelo site: os votos têm situação (válido ou invalidado) e histórico, e há cópias de segurança.
- **Arquivos da festa** ficam com nomes aleatórios: só abre quem tem o endereço exato.

## 🗂️ O que tem na pasta

```
web/                  → o site (é isto que vai para o ar)
  js/config.js        → endereço e chave pública do Supabase (o instalador preenche)
supabase/instalar.sql → o banco inteiro num arquivo só
colocar-no-ar.*       → o instalador (Windows .bat, Mac .command, Linux .sh)
instalar-app.*        → o painel como programa no computador
assets/               → ícone, fundos e molduras para montar peças no Canva
dados/                → gerador do banco de filmes das sugestões
scripts/              → servidor local, instalador e geradores
```

Feito com HTML, CSS e JavaScript puro: sem build, sem dependências para o site rodar.

## 🌎 In English

**MyAwards** lets anyone run their own awards: guests nominate and vote from their phones, you tally the results in an admin panel, and at the party you present the winners in a live ceremony with envelopes, music, photos and videos. Free to host (GitHub Pages + Supabase), works offline for the admin, installable as an app, in Portuguese or English. Download **[MyAwards.zip](https://github.com/thenauan/myawards/releases/latest/download/MyAwards.zip)**, install [Node.js](https://nodejs.org) and [Git](https://git-scm.com/downloads), run `colocar-no-ar` (`.bat` on Windows, `.command` on Mac, `.sh` on Linux) and paste a Supabase access token and a GitHub token (scopes *repo* and *workflow*) when asked. To try it first, run `abrir-site.bat` (or `node scripts/serve.mjs 5501`) and tap **Abrir demonstração** (open demo).

## 📜 Licença

Código aberto sob a [licença MIT](LICENSE): use, mude e compartilhe à vontade. As bibliotecas incluídas em `web/vendor/` têm as próprias licenças, indicadas no topo de cada arquivo.
