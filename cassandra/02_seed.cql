-- VibeStream — Marco 1 — Cassandra: massa de dados inicial (seed)
-- GERADO por tools/gerar_seed_cassandra.py — não editar à mão.
-- Contagens por (usuário, música) = peso 'vezes' das arestas :OUVIU do Neo4j.
-- Horários gravados em UTC (+0000).

USE vibestream;

-- 9921 — Ana (11 reproduções)
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-19 18:00:00+0000', e97ca5b2-b66a-5413-aedf-afef774740ee, 401, 213);  -- Midnight Drive
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-19 17:55:00+0000', 94838703-6c33-50ae-bd23-e42894cd52be, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-19 17:51:00+0000', 376bfad0-27b6-5431-bfe5-8e40b8369cb7, 122, 245);  -- City Lights
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-19 17:47:00+0000', f828341e-a75d-58be-9e98-6448523de512, 553, 201);  -- Paper Planes
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-18 18:30:00+0000', 234432f2-261c-579a-ba08-6e0130e9dc11, 122, 245);  -- City Lights
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-18 18:25:00+0000', f11a33a3-57e3-5001-a636-9bbb644588ef, 401, 213);  -- Midnight Drive
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-18 18:20:00+0000', 23c8477d-4e0a-50ed-b3dc-8feeedf6161c, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-18 18:15:00+0000', b156c1f2-add7-51a6-8581-4387ff4ff523, 401, 213);  -- Midnight Drive
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-17 18:30:00+0000', 5ffdf657-f995-52ab-9f6a-5b066a61b7ab, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-17 18:25:00+0000', b02d51be-5c72-582e-a646-a8ee07aa9eb5, 401, 213);  -- Midnight Drive
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9921, '2026-09-17 18:20:00+0000', 2ef3ab0a-c41d-5451-8c09-5d06147b8eeb, 401, 213);  -- Midnight Drive

-- 9922 — Bruno (20 reproduções)
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-18 18:23:00+0000', 7c2e086e-ab30-5e1f-ba71-74066dde11f4, 401, 213);  -- Midnight Drive
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-18 18:18:00+0000', 42a9c3f4-8700-554f-8b5a-8e02227aab23, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-18 18:13:00+0000', 68ed72d6-41cc-5e2b-a66d-c4af6fec4fc0, 611, 224);  -- Electric Rain
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-18 18:08:00+0000', 744158ab-6267-57f2-82e5-3f3837a98e9a, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-17 18:23:00+0000', 2eb6c733-8321-5995-9f34-5a687db8ea45, 401, 213);  -- Midnight Drive
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-17 18:18:00+0000', d69c17a3-23e4-54ba-b82e-94394322fa30, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-17 18:13:00+0000', 91a2c64a-a044-53b9-95a0-3c823b3f738e, 611, 224);  -- Electric Rain
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-17 18:08:00+0000', d5e68236-77f6-5019-a20b-60d09a2bb99b, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-16 18:23:00+0000', 7e23dd50-22e5-5a13-80c5-a514d20915f5, 401, 213);  -- Midnight Drive
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-16 18:18:00+0000', f54ad755-2786-5039-ab04-236674fb7983, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-16 18:13:00+0000', d2d04fb8-7c30-5cd4-8c8e-1acf2d702cef, 611, 224);  -- Electric Rain
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-16 18:08:00+0000', c797575d-f3b0-5a44-b0a0-66621ab697ea, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-15 18:23:00+0000', 1e98736e-8f0d-52ae-bc12-e2f001e6b0db, 401, 213);  -- Midnight Drive
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-15 18:18:00+0000', d0cf8d00-5572-59d0-b4a6-6f325a869687, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-15 18:13:00+0000', c246423a-1dd7-5c0f-9028-ac6f08e746f6, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-15 18:08:00+0000', c69c1420-78b8-5a49-a1db-eeafd66dd692, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-14 18:23:00+0000', 57156555-5217-57e4-bc43-630f84ac5a20, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-14 18:18:00+0000', 2c2bda65-f641-5a39-b46d-d58fe68d0046, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-14 18:13:00+0000', be1531be-0cd5-5794-84d1-4cd88c90eb66, 872, 198);  -- Static Waves
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9922, '2026-09-14 18:08:00+0000', 309e5c98-dca4-5166-8a9f-1d35c462348f, 610, 230);  -- Solar Flare

-- 9923 — Carla (19 reproduções)
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-18 18:16:00+0000', edabe797-e443-5020-964e-f8ff10885d85, 122, 245);  -- City Lights
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-18 18:11:00+0000', ace15179-53e6-54aa-b23f-1db91133db4a, 553, 201);  -- Paper Planes
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-18 18:06:00+0000', e4667919-9372-5dbe-a873-d4e312274da0, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-18 18:01:00+0000', 4552f172-7627-551d-aa6c-94906b5d20e3, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-17 18:16:00+0000', 945b8fd6-5ff5-5e57-a641-ef8414581ec1, 122, 245);  -- City Lights
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-17 18:11:00+0000', 307aecec-ef81-5776-9c73-0b11e84f3784, 553, 201);  -- Paper Planes
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-17 18:06:00+0000', 743bf2f6-0c9a-59a6-96b7-36c1b637855b, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-17 18:01:00+0000', 1458fe38-18fb-50b3-8e4c-fac1383529f0, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-16 18:16:00+0000', 9b677df1-884b-5181-ad63-715441766298, 122, 245);  -- City Lights
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-16 18:11:00+0000', 8178ba02-f585-56a9-bb02-aab67fda7e49, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-16 18:06:00+0000', 142d78e4-0b08-5b8d-9d82-3e8a7c172ad3, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-16 18:01:00+0000', 1ae18937-c0e5-598c-91ae-cd85d6093c85, 122, 245);  -- City Lights
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-15 18:16:00+0000', 1252afc2-5beb-5b45-97c2-90c4b563dad0, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-15 18:11:00+0000', 2b2b124a-5b0a-5fc0-ac40-e778f818406b, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-15 18:06:00+0000', a4786f87-4633-5c6a-9759-386d22ddc17b, 122, 245);  -- City Lights
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-15 18:01:00+0000', 719a525a-b1c0-5608-8eb3-0e28e43213dd, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-14 18:16:00+0000', 4212eb42-5344-5407-9cc0-a93d095b799a, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-14 18:11:00+0000', db601a06-d10f-59e6-9058-afe91a651169, 610, 230);  -- Solar Flare
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9923, '2026-09-14 18:06:00+0000', d7a2838a-8dab-591d-83d0-a592d4f86de1, 610, 230);  -- Solar Flare

-- 9924 — Diego (11 reproduções)
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-18 18:09:00+0000', bc901934-ab2a-5123-bb44-8813bbdb3ade, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-18 18:04:00+0000', fa7e95a6-3c34-582e-90fe-8247566ea42b, 613, 192);  -- Night Bus
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-18 17:59:00+0000', 9edb36da-1418-5340-9ad7-052a50fc5c47, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-18 17:54:00+0000', dd0be8e2-b483-56e5-b5cc-57538b68c0a6, 613, 192);  -- Night Bus
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-17 18:09:00+0000', 0eb3f782-e588-50c7-97bd-901c463d3eee, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-17 18:04:00+0000', aaa50950-0450-5ce0-b23b-61666b4fea57, 613, 192);  -- Night Bus
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-17 17:59:00+0000', 69d9e6ff-ad48-58d8-aa42-f54c0b8cf5c9, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-17 17:54:00+0000', 0c681d1b-54b1-57ca-8d8c-86f5d78eefc2, 613, 192);  -- Night Bus
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-16 18:09:00+0000', d27a313c-8cf3-5fb0-817f-a93eda7006e8, 612, 185);  -- Quiet Horizon
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-16 18:04:00+0000', ed2ba04d-3f47-590f-bb7c-8e0d9857ecf0, 613, 192);  -- Night Bus
INSERT INTO historico_usuario_v2 (usuario_id, data_reproducao, evento_id, musica_id, duracao_segundos) VALUES (9924, '2026-09-16 17:59:00+0000', aed7b0b7-4990-555b-a211-ba89af7055b4, 612, 185);  -- Quiet Horizon
