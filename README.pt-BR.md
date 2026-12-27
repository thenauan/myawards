> 🇺🇸 **English:** [Read this README in English](README.md)

# 🏆 MyAwards

✨ **Organize sua própria premiação, do zero e de graça.** Seus amigos indicam e votam pelo celular, você apura tudo em um painel administrativo e, na grande noite, revela os vencedores em uma cerimônia de verdade, com envelopes, música, fotos e vídeos.

Premie o que quiser: filmes, séries, música, jogos, livros, sua família, sua turma, seu escritório… As categorias, regras, nome, marca e ícone são todos seus.

⬇️ **[Baixar o MyAwards](https://github.com/thenauan/myawards/releases/latest/download/MyAwards.zip)**

> 🎬 **Quer dar uma olhada antes?** Descompacte o arquivo e dê um duplo clique em `open-site.bat` (no Mac ou Linux: abra um terminal na pasta, execute `node scripts/serve.mjs 5501` e acesse `http://localhost:5501`). Toque em **Abrir demonstração**: os dados são de exemplo e ficam apenas no seu navegador, então explore à vontade.

> 🌎 O aplicativo fala **português e inglês**: cada dispositivo escolhe seu idioma (segue o padrão do navegador e pode ser alterado no menu). Os instaladores estão em inglês; apenas os comentários do código estão em português.

## 🎟️ Para os votantes

- 🗳️ **Indicações:** todos indicam seus favoritos em cada categoria, em ordem de preferência.
- 📋 **Pré-seleção (opcional):** uma fase entre as indicações e a votação final, na qual as pessoas convidadas escolhem seus favoritos a partir de uma lista mais longa.
- ⭐ **Votação:** definidos os finalistas, todos votam em quem deve vencer.
- 🎲 **Bolão:** dê seus palpites sobre quem vai levar cada prêmio e dispute o pódio dos melhores palpiteiros.
- 🎬 **Cerimônia:** na festa, os vencedores são revelados ao vivo, categoria por categoria.

Os votantes entram apenas com e-mail e um PIN, sem precisar criar conta. Funciona em celulares e computadores. 📱💻

## 🎁 Para o organizador

- 🧭 **Configuração inicial guiada:** na primeira vez que você abre o painel, um passo a passo pede o nome, a marca, o modelo de premiação (com categorias prontas) e as datas. Tudo pode ser alterado depois.
- 🧮 **Apuração automática:** voto ranqueado ou mais citados para indicações; maioria de votos ou ranking para a votação final. Os empates ficam por sua conta.
- 👥 **Quem vota:** adicione fases (como uma pré-seleção), agrupe votantes em painéis (um júri, por exemplo) com um código de convite pessoal para cada um e escolha quem vota em cada fase e categoria: todos, alguns painéis ou pessoas específicas. O banco de dados garante o cumprimento das regras, impedindo que alguém vote onde não tem permissão.
- 🎨 **Identidade própria:** nome, marca, ícone, cores do tema, categorias e regras de cada uma.
- 📺 **Apresentação ao vivo:** telas de cerimônia com fotos, vídeos, música e narração. A voz pode ser gerada automaticamente, gravada com seu microfone ou enviada por arquivo.
- 📣 **Divulgação:** convite, abertura de fases, indicados, vencedores e o pódio do bolão em imagens prontas para stories, além de cartões de envelope prontos para impressão.
- 📴 **Funciona offline** no painel e na apresentação: apenas a votação precisa de conexão.
- 📲 **Instalável como aplicativo** em computadores, Android e iPhone.
- 🪶 **Modo leve** para dispositivos mais simples.
- 💸 **Gratuito:** o site roda no GitHub Pages e os dados ficam no Supabase, ambos nos planos gratuitos.

## 🚀 Colocando sua premiação no ar

Leva cerca de 15 minutos. Você vai precisar de um computador (Windows, Mac ou Linux) e duas contas gratuitas: **Supabase** (onde os votos são armazenados) e **GitHub** (onde o site fica hospedado).

### 1. Baixe e prepare
1. Baixe o **[MyAwards.zip](https://github.com/thenauan/myawards/releases/latest/download/MyAwards.zip)** e descompacte-o (no Windows: clique com o botão direito → **Extrair Tudo**).
2. Instale o **[Node.js](https://nodejs.org)** (botão **LTS**; basta clicar em Avançar até concluir) e o **[Git](https://git-scm.com/downloads)** (também só Avançar).

### 2. Obtenha as duas chaves
O instalador vai pedir ambas; deixe essas páginas abertas.
- 🗄️ **Supabase:** crie sua conta em [supabase.com](https://supabase.com) e abra [Account → Access Tokens](https://supabase.com/dashboard/account/tokens). Clique em **Generate new token**, dê qualquer nome e copie a chave (ela começa com `sbp_`).
- 🐙 **GitHub:** crie sua conta em [github.com](https://github.com) e abra [github.com/settings/tokens/new](https://github.com/settings/tokens/new). Em *Note*, digite `installer`; em *Expiration*, escolha **7 days**; marque **repo** e **workflow**; clique em **Generate token** no final da página e copie a chave (ela começa com `ghp_`).

### 3. Execute o instalador
Na pasta descompactada:
- **Windows:** dê um duplo clique em `go-live.bat`.
- **Mac:** dê um duplo clique em `go-live.command`. Se o Mac bloquear a abertura: clique com o botão direito → **Abrir** → **Abrir**.
- **Linux:** abra um terminal na pasta e execute `sh go-live.sh`.

Cole as chaves quando solicitado (no Windows, clique com o botão direito dentro da janela para colar) e pressione **Enter** para aceitar os padrões. Ele cria o banco de dados, configura o login e publica o site. Ao final, exibe:
- o **link do site**, para enviar aos seus convidados;
- o **link do painel**, só para você;
- o **código de administrador** (`XXXX-XXXX`). **Anote-o**: ele não é enviado por e-mail.

O site pode levar cerca de 2 minutos para abrir pela primeira vez.

### 4. Abra o painel
1. Abra o link do painel, digite seu e-mail, escolha uma senha e toque em **Entrar**. O painel percebe que é sua primeira vez e cria sua conta.
2. Clique no link que chegar no seu e-mail. O painel faz o login automaticamente.
3. Digite o código de administrador.
4. Siga a configuração inicial: nome, marca, modelo e datas. Pronto! 🎉

As chaves permanecem apenas na memória enquanto o instalador executa. Depois, você pode excluí-las nas mesmas páginas onde as criou.

### 🔄 Atualizando para uma nova versão
Baixe o novo zip, descompacte e execute o `go-live` novamente: ele atualiza o banco de dados (sem apagar nada) e o site. O painel mostra uma vez o que mudou.

### 🧰 Sem o instalador (configuração manual)
1. **Supabase:** crie um projeto gratuito em [supabase.com](https://supabase.com). No **SQL Editor**, clique em **New query**, cole todo o conteúdo de `supabase/instalar.sql` e clique em **Run** (se aparecer um aviso de "destructive operations", confirme: o arquivo não apaga dados). O resultado mostra seu **código de administrador**: anote-o.
2. Em **Authentication → Sign In / Providers**, deixe apenas e-mail e senha ativados, com **Confirm email** ligado.
3. Em **Authentication → URL Configuration**, coloque o link do site em **Site URL** (por exemplo `https://seu-usuario.github.io/myawards/`) e o mesmo link terminando com `**` em **Redirect URLs**.
4. Em **Project Settings → API**, copie a *Project URL* e a chave *anon/publishable* para `web/js/config.js`. Essa chave pode ser pública. **Nunca** coloque a chave *secret* (marcada como *secret* ou *service role*) no site.
5. **Site:** o site é apenas a pasta `web/`. No GitHub, crie um repositório, envie os arquivos e, em **Settings → Pages**, escolha **GitHub Actions** como origem. Sem o GitHub, arraste a pasta `web` para [app.netlify.com/drop](https://app.netlify.com/drop), ou use Cloudflare Pages ou Vercel.

Perdeu o código de administrador? No SQL Editor, execute: `select value from private.secrets where name = 'admin_code';`

### 🖥️ Extras no seu computador (opcional)
- **Painel como aplicativo de desktop:** `install-app.bat` (Windows), `install-app.command` (Mac) ou `sh install-app.sh` (Linux) cria um atalho que abre o painel em sua própria janela, com o nome e o ícone da sua premiação.
- **Testar sem publicar:** `open-site.bat` abre o site em `http://localhost:5501`.
- **Base de filmes para sugestões:** uma já vem integrada; para montar a da sua temporada, veja [dados/LEIA-ME.md](dados/LEIA-ME.md). Você também pode importar planilhas no painel, em **Configurações → Dados**.

No painel, a aba **Ajuda** explica cada tela em detalhes.

## 🛡️ Segurança e privacidade

- **No GitHub (público):** apenas o código do site e o endereço do Supabase com a chave pública, que foi feita para ser pública: sem login e sem passar pelas regras do banco de dados, ela não consegue ler nada.
- **No Supabase (privado):** votantes, e-mails, PINs, votos, backups, detalhes da festa e arquivos da apresentação. Apenas administradores podem vê-los.
- **PIN:** armazenado como hash; cinco tentativas erradas bloqueiam o acesso por 10 minutos.
- **Administrador:** toda conta, inclusive a primeira, só se torna administradora com o código exibido no Supabase.
- **Nada é apagado** pelo site: os votos têm status (válido ou invalidado) e histórico, e existem backups.
- **Arquivos da festa** recebem nomes aleatórios: apenas quem tiver o endereço exato consegue abri-los.

## 🗂️ O que há na pasta

```
web/                  → o site (é isso que vai para o ar)
  js/config.js        → endereço do Supabase e chave pública (o instalador preenche)
supabase/instalar.sql → todo o banco de dados em um único arquivo
go-live.*             → o instalador (Windows .bat, Mac .command, Linux .sh)
install-app.*         → o painel como aplicativo de desktop
open-site.bat         → abre o site no seu computador
assets/               → ícone, fundos e molduras para criar artes no Canva
dados/                → gerador da base de filmes para sugestões
scripts/              → servidor local, instalador e geradores
```

HTML, CSS e JavaScript puros: sem etapa de build e sem dependências para o site funcionar.

## 📜 Licença

Código aberto sob a [licença MIT](LICENSE): use, modifique e compartilhe livremente. As bibliotecas incluídas em `web/vendor/` mantêm suas próprias licenças, indicadas no topo de cada arquivo.
