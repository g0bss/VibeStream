# VibeStream — demonstração integrada

Este pacote acrescenta `app_demo.py` ao projeto do grupo. A aplicação é um menu em Python que simula o player e conecta os quatro bancos; ela não reproduz áudio. Usa o catálogo real do MongoDB, a sessão no Redis, o histórico no Cassandra e as recomendações no Neo4j. Código-base: commit `62aa283c6dbbd4cc4a9c766c7188dc17dc4ac96e`.

## Preparação no Windows

1. Abra o Docker Desktop e aguarde o mecanismo ficar pronto. Abra PowerShell na pasta deste projeto.
2. Suba os bancos: `docker compose up -d`
3. Confira o estado com `docker compose ps`. Aguarde especialmente o Cassandra ficar `healthy`. Os contêineres de seed Redis e Cassandra podem encerrar normalmente com código 0.
4. Crie o ambiente: `py -m venv .venv`
5. Instale as dependências: `.\.venv\Scripts\python.exe -m pip install -r requirements.txt`
6. Em uma instalação nova do projeto, inicialize o grafo uma vez: `.\.venv\Scripts\python.exe neo4j_service.py`. O seed define os contadores apenas ao criar relações; reaplicá-lo não reinicia contadores existentes nem remove relações duplicadas criadas anteriormente. Para conferir, acesse `http://localhost:7474` (usuário `neo4j`, senha `vibestream123`) e rode `MATCH (n) RETURN count(n);`.
7. Inicie o menu: `.\.venv\Scripts\python.exe app_demo.py`

MongoDB executa os scripts em `mongo/init` somente quando o volume é criado pela primeira vez. Se foi iniciado com um volume anterior que não contém a carga, a atualização do arquivo não carrega os dados automaticamente. Consulte o grupo antes de qualquer reset; `docker compose down -v` apaga os volumes persistentes de Cassandra, MongoDB e Neo4j.

## Roteiro funcional sugerido

1. Selecione Ana (9921). A opção 9, seguida de 1, mostra recomendações colaborativas. Com o seed original, Solar Flare (610) deve aparecer em primeiro com relevância 2. Essa é uma expectativa do seed, confirme na sua execução.
2. Escolha 1 e pesquise `Indie Rock`; os dados exibidos vêm do MongoDB.
3. Escolha 2 e informe `401`. Caso o seed do Redis já tenha aberto uma sessão, confirme a substituição. A opção 3 mostra a sessão e o TTL no Redis.
4. Use 4 para atualizar o tempo, depois 5 e 6 para pausar e retomar. As operações são simuladas.
5. Escolha 7 e confirme: a duração cadastrada no MongoDB é registrada no Cassandra; o Neo4j recebe a atualização; a sessão é encerrada no Redis.
6. Escolha 8 para conferir o evento no histórico. A opção 9 consulta o grafo e busca os dados completos das recomendações no MongoDB.

As durações foram alinhadas com o catálogo MongoDB: 610=230, 611=224, 612=185 e 613=192 segundos. Volumes MongoDB antigos não são atualizados automaticamente pela alteração do seed.

## Cuidados de operação e limites

- As gravações no Cassandra, Neo4j e Redis são independentes. Não há transação distribuída, fila durável nem recuperação automática. Uma falha pode deixar os bancos divergentes; o programa informa quando a atualização do grafo não foi confirmada. Se houver timeout, a operação pode ter sido aplicada apesar do erro: confira os dados antes de repetir.
- Se Cassandra confirmar a gravação e o grafo falhar, a aplicação tenta encerrar a sessão para evitar outra gravação acidental do histórico. Se o encerramento também falhar, a sessão pode continuar ativa; verifique antes de finalizá-la novamente.
- A versão local usa apenas um nó Cassandra, sem demonstrar replicação ou tolerância a falhas. As configurações e credenciais são para desenvolvimento local.
- Uma sessão não equivale a uma reprodução real de áudio. A conclusão é manual e registra a duração total cadastrada, independentemente do tempo informado no menu.
- Não é um sistema de royalties; um identificador exclusivo de evento, idempotência, auditoria e recuperação confiável seriam necessários para dados financeiros.
- A sessão Redis pode expirar após 30 minutos sem atualização. O Neo4j deve conter os usuários e músicas do contrato. Se o catálogo estiver vazio, confira o volume e o seed MongoDB.

## Verificações

Execute os testes locais sem bancos: `.\.venv\Scripts\python.exe -m unittest discover -s tests -v`. Eles validam a coordenação com objetos simulados, não substituem o teste ponta a ponta com os bancos.

## Roteiro de apresentação e vídeo de backup (7–8 minutos)

1. **0:00–0:45 — problema:** explique sessões frequentes e histórico crescente; a solução usa persistência poliglota.
2. **0:45–2:00 — arquitetura:** apresente Redis, Cassandra, MongoDB e Neo4j, com os papéis de cada banco e o contrato de IDs.
3. **2:00–4:45 — demonstração:** execute o roteiro funcional acima, exibindo busca, sessão, atualização, histórico e recomendações. Mostre os comandos no menu e o nome do banco em cada etapa.
4. **4:45–6:00 — modelagem:** explique Hash/TTL, chave de partição e ordenação Cassandra, documentos embutidos e relacionamentos do grafo.
5. **6:00–7:00 — lições:** fale de sincronização de IDs, gravações em bancos diferentes e complexidade operacional; diferencie Docker local de uma infraestrutura distribuída.
6. **7:00–7:30 — fechamento:** retome o objetivo e responda perguntas. Ajuste com cronômetro para ficar entre 5 e 10 minutos.

Grave a tela e sua voz com os bancos já iniciados, mostre o terminal inteiro e teste o arquivo gravado antes da apresentação. Uma gravação real depende da execução no computador do grupo.

## Histórico Cassandra anterior

A versão atual usa `historico_usuario_v2` e não altera nem remove a tabela anterior. Dados antigos não são migrados automaticamente; preserve os volumes e planeje uma migração antes de utilizar dados não pertencentes ao seed. Em um ambiente já existente, aplique a nova estrutura e o seed com `docker compose run --rm cassandra-seed` após o Cassandra ficar saudável. O seed usa IDs determinísticos para que sua reaplicação não duplique os exemplos.
