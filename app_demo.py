"""Demonstração interativa de integração VibeStream. Não reproduz áudio real."""
import re
from datetime import datetime, timezone

USUARIOS = {9921: 'Ana', 9922: 'Bruno', 9923: 'Carla', 9924: 'Diego'}


def formatar_faixa(faixa):
    artista = faixa.get('artista') or {}
    nome = artista.get('nome', 'desconhecido') if isinstance(artista, dict) else artista
    segundos = int(faixa.get('duracao_segundos', 0))
    return (f"{faixa['musica_id']} | {faixa.get('titulo', 'Sem título')} | {nome} | "
            f"{faixa.get('genero', 'Sem gênero')} | {segundos // 60:02d}:{segundos % 60:02d}")


class Aplicacao:
    def __init__(self, mongo, redis, cassandra, neo4j, usuario_id=9921):
        self.mongo, self.redis, self.cassandra, self.neo4j = mongo, redis, cassandra, neo4j
        self.usuario_id = usuario_id

    def buscar(self, termo):
        # O serviço usa regex: escapar garante busca literal, inclusive para '[' ou '.'.
        return self.mongo.buscar_por_genero_ou_artista(re.escape(termo.strip()))

    def iniciar(self, musica_id):
        musica = self.mongo.buscar_musica_por_id(musica_id)
        if not musica:
            raise ValueError('Música não encontrada no catálogo.')
        return self.redis.iniciar_reproducao(self.usuario_id, musica_id)

    def finalizar(self):
        sessao = self.redis.obter_sessao(self.usuario_id)
        if not sessao:
            raise ValueError('Não há sessão ativa para finalizar.')
        musica = self.mongo.buscar_musica_por_id(sessao['musica_atual'])
        if not musica:
            raise ValueError('A música da sessão não existe no catálogo; nada foi registrado.')
        # Não refazer automaticamente chamadas após timeout: o banco pode ter gravado.
        evento = self.cassandra.registrar_reproducao(
            self.usuario_id, musica['musica_id'], int(musica['duracao_segundos']),
            data_reproducao=datetime.now(timezone.utc))
        try:
            grafo = self.neo4j.registrar_reproducao(self.usuario_id, musica['musica_id'])
            aviso = None if grafo else 'Usuário ou música ausente no grafo; atualize o Neo4j manualmente.'
        except Exception as exc:
            aviso = f'Atualização do grafo não confirmada ({exc}). Verifique o Neo4j antes de tentar novamente.'
        # Encerrar evita repetir a finalização com um segundo evento.
        try:
            self.redis.encerrar_sessao(self.usuario_id)
        except Exception as exc:
            aviso = (aviso or '') + f' Não foi possível encerrar a sessão Redis ({exc}); não finalize novamente sem verificar.'
        return evento, aviso

    def recomendacoes(self, tipo):
        registros = (self.neo4j.recomendar_por_usuarios_similares(self.usuario_id)
                     if tipo == 'usuarios' else self.neo4j.recomendar_por_genero(self.usuario_id))
        return [(r, self.mongo.buscar_musica_por_id(r['musica_id'])) for r in registros]


def numero(prompt):
    try:
        return int(input(prompt).strip())
    except ValueError:
        raise ValueError('Digite um número inteiro válido.')


def main():
    from mongo_service import MongoService
    from redis_service import RedisService
    from cassandra_service import CassandraService
    from neo4j_service import Neo4jService

    mongo = redis = cassandra = neo4j = None
    try:
        print('Conectando aos bancos. O Cassandra pode demorar para iniciar...')
        mongo, redis = MongoService(), RedisService()
        mongo.client.admin.command('ping')
        redis.client.ping()
        cassandra, neo4j = CassandraService(), Neo4jService()
        neo4j.driver.verify_connectivity()
        app = Aplicacao(mongo, redis, cassandra, neo4j)
        print('Bancos acessíveis. A reprodução é simulada; não há áudio.')
        while True:
            print(f'\nVibeStream | {USUARIOS[app.usuario_id]} ({app.usuario_id})')
            print('1 Buscar músicas  2 Dar play  3 Ver sessão  4 Atualizar tempo')
            print('5 Pausar  6 Retomar  7 Finalizar faixa  8 Histórico')
            print('9 Recomendações  10 Trocar usuário  0 Sair')
            opcao = input('Escolha: ').strip()
            try:
                if opcao == '0':
                    break
                elif opcao == '1':
                    termo = input('Título, artista ou gênero (vazio lista tudo): ')
                    faixas = app.buscar(termo)
                    print('\n'.join(formatar_faixa(f) for f in faixas) or 'Nenhuma música encontrada.')
                elif opcao == '2':
                    mid = numero('ID da música: ')
                    if redis.obter_sessao(app.usuario_id):
                        if input('Há uma sessão ativa. Substituir sem registrar a anterior? (s/N): ').lower() != 's':
                            continue
                    print('Sessão iniciada:', app.iniciar(mid))
                elif opcao == '3':
                    sessao = redis.obter_sessao(app.usuario_id)
                    if sessao:
                        faixa = mongo.buscar_musica_por_id(sessao['musica_atual'])
                        print(formatar_faixa(faixa) if faixa else 'Música ausente no catálogo.')
                        print(f"Estado: {sessao['estado']} | Tempo: {sessao['tempo_reproducao']} | TTL: {sessao['ttl_segundos']} s")
                    else:
                        print('Nenhuma sessão ativa.')
                elif opcao == '4':
                    seg = numero('Tempo em segundos: ')
                    if seg < 0:
                        raise ValueError('O tempo não pode ser negativo.')
                    print('Tempo atualizado.' if redis.atualizar_tempo(app.usuario_id, seg) else 'Não há sessão ativa.')
                elif opcao in ('5', '6'):
                    ok = redis.pausar(app.usuario_id) if opcao == '5' else redis.retomar(app.usuario_id)
                    print(('Pausado.' if opcao == '5' else 'Retomado.') if ok else 'Não há sessão ativa.')
                elif opcao == '7':
                    print('A conclusão registra a duração total da música no histórico.')
                    if input('Confirmar conclusão? (s/N): ').lower() != 's':
                        continue
                    evento, aviso = app.finalizar()
                    print('Histórico registrado no Cassandra:', evento)
                    print('Neo4j atualizado.' if not aviso else 'ATENÇÃO: ' + aviso)
                elif opcao == '8':
                    historico = cassandra.ultimas_musicas(app.usuario_id, 50)
                    if not historico:
                        print('Histórico vazio.')
                    for item in historico:
                        faixa = mongo.buscar_musica_por_id(item['musica_id'])
                        print(f"{item['data_reproducao']} | {formatar_faixa(faixa) if faixa else 'ID ' + str(item['musica_id'])} | ouvidos: {item['duracao_segundos']} s")
                elif opcao == '9':
                    tipo = input('1 Usuários semelhantes | 2 Gênero: ').strip()
                    if tipo not in ('1', '2'):
                        raise ValueError('Escolha 1 ou 2.')
                    resultado = app.recomendacoes('usuarios' if tipo == '1' else 'genero')
                    if not resultado:
                        print('Nenhuma recomendação encontrada.')
                    for registro, faixa in resultado:
                        print(f"{formatar_faixa(faixa) if faixa else 'ID ' + str(registro['musica_id']) + ' ausente no MongoDB'} | pontuação: {registro.get('relevancia', registro.get('score'))}")
                elif opcao == '10':
                    uid = numero('Usuário: 9921 Ana, 9922 Bruno, 9923 Carla, 9924 Diego: ')
                    if uid not in USUARIOS:
                        raise ValueError('Usuário não cadastrado na demonstração.')
                    app.usuario_id = uid
                else:
                    print('Opção inválida.')
            except Exception as exc:
                print(f'Não foi possível concluir a operação: {exc}')
                print('Se houve falha de conexão durante uma gravação, verifique os dados antes de repetir.')
    except (EOFError, KeyboardInterrupt):
        print('\nDemonstração encerrada.')
    except Exception as exc:
        print(f'Falha ao iniciar: {exc}\nConfira os quatro bancos, os seeds e as instruções em GUIA_MEMBRO4.md.')
    finally:
        if neo4j: neo4j.close()
        if cassandra: cassandra.close()
        if redis: redis.close()
        if mongo: mongo.client.close()


if __name__ == '__main__':
    main()
