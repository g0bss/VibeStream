from pathlib import Path
import sys
import unittest
from unittest.mock import Mock

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from app_demo import Aplicacao


class FluxoDemoTests(unittest.TestCase):
    def setUp(self):
        self.mongo, self.redis, self.cassandra, self.neo = (Mock() for _ in range(4))
        self.app = Aplicacao(self.mongo, self.redis, self.cassandra, self.neo)
        self.faixa = {'musica_id': 401, 'titulo': 'Midnight Drive', 'duracao_segundos': 213}
        self.mongo.buscar_musica_por_id.return_value = self.faixa
        self.redis.obter_sessao.return_value = {'musica_atual': 401}
        self.cassandra.registrar_reproducao.return_value = {'musica_id': 401}
        self.neo.registrar_reproducao.return_value = {'vezes': 6}

    def test_conclusao_grava_historico_atualiza_grafo_e_encerra(self):
        evento, aviso = self.app.finalizar()
        self.assertEqual(evento['musica_id'], 401)
        self.assertIsNone(aviso)
        self.assertEqual(self.cassandra.registrar_reproducao.call_args.args, (9921, 401, 213))
        self.neo.registrar_reproducao.assert_called_once_with(9921, 401)
        self.redis.encerrar_sessao.assert_called_once_with(9921)

    def test_falha_cassandra_nao_atualiza_grafo_nem_apaga_sessao(self):
        self.cassandra.registrar_reproducao.side_effect = ConnectionError('indisponível')
        with self.assertRaises(ConnectionError):
            self.app.finalizar()
        self.neo.registrar_reproducao.assert_not_called()
        self.redis.encerrar_sessao.assert_not_called()

    def test_falha_grafo_mostra_aviso_e_evitar_repeticao_historico(self):
        self.neo.registrar_reproducao.side_effect = ConnectionError('indisponível')
        _, aviso = self.app.finalizar()
        self.assertIn('não confirmada', aviso)
        self.redis.encerrar_sessao.assert_called_once_with(9921)

    def test_musica_inexistente_nao_inicia_sessao(self):
        self.mongo.buscar_musica_por_id.return_value = None
        with self.assertRaises(ValueError):
            self.app.iniciar(999)
        self.redis.iniciar_reproducao.assert_not_called()

    def test_recomendacoes_recebem_detalhes_do_catalogo(self):
        self.neo.recomendar_por_usuarios_similares.return_value = [{'musica_id': 610, 'relevancia': 2}]
        self.mongo.buscar_musica_por_id.return_value = {'musica_id': 610, 'titulo': 'Solar Flare'}
        resultados = self.app.recomendacoes('usuarios')
        self.assertEqual(resultados[0][1]['titulo'], 'Solar Flare')
        self.mongo.buscar_musica_por_id.assert_called_with(610)

    def test_busca_escapa_metacaracteres_regex(self):
        self.app.buscar('Rock [ao vivo]')
        self.mongo.buscar_por_genero_ou_artista.assert_called_once_with(r'Rock\ \[ao\ vivo\]')


if __name__ == '__main__':
    unittest.main()
