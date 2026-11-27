-- Ruins of Lordaeron, Dalaran Sewers and Ring of Valor arena wander nodes, linked only within their arena,
-- so the arena skirmish bots can play every arena (Nagrand and Blade's Edge have theirs already).
-- A spawn node (flags 3 = alliance, 5 = horde) at each team start, the rest a basic loop round the arena;
-- every link is a complete AcoreNav path (wow_autoplay --nav-path, 2026-11-27).
-- Ring of Valor: the spawn nodes are in the elevator pits, the bots are lifted to the floor (z 28.3) when
-- the fences open (BattlegroundRV, USE_CUSTOM_CHANGES).
-- No hard-coded ids: the nodes are found by name, removed and re-added from the next free id,
-- so a re-run replaces them instead of duplicating them. On a fresh db they get 5172-5199.
DELETE FROM `creature_template_npcbot_wander_nodes` WHERE `mapid` IN (572, 617, 618) AND `name` IN (
    'RuinsOfLordaeronSpawn1', 'RuinsOfLordaeronGate1', 'RuinsOfLordaeronSpawn2', 'RuinsOfLordaeronGate2',
    'RuinsOfLordaeronTombW', 'RuinsOfLordaeronTombE', 'RuinsOfLordaeronBuffW', 'RuinsOfLordaeronBuffE',
    'DalaranSewersSpawn1', 'DalaranSewersPipe1', 'DalaranSewersSpawn2', 'DalaranSewersPipe2',
    'DalaranSewersW', 'DalaranSewersS', 'DalaranSewersE', 'DalaranSewersN', 'DalaranSewersBuffN', 'DalaranSewersBuffS',
    'RingOfValorSpawn1', 'RingOfValorSpawn2', 'RingOfValorCenter1', 'RingOfValorCenter2',
    'RingOfValorNW', 'RingOfValorNE', 'RingOfValorSW', 'RingOfValorSE', 'RingOfValorBuffW', 'RingOfValorBuffE');

-- Ruins of Lordaeron (map 572): the tomb in the middle, a buff on each side
SET @BASE := (SELECT COALESCE(MAX(`id`), 0) + 1 FROM `creature_template_npcbot_wander_nodes`);

INSERT INTO `creature_template_npcbot_wander_nodes`(`id`, `name`, `mapid`, `zoneid`, `areaid`, `minlevel`, `maxlevel`, `flags`, `x`, `y`, `z`, `o`, `links`) VALUES
(@BASE+0, 'RuinsOfLordaeronSpawn1', 572, 3968, 3968, 10, 80, 3, 1277.87, 1744.90, 32.50, 4.71, CONCAT(@BASE+1, ':0')),
(@BASE+1, 'RuinsOfLordaeronGate1',  572, 3968, 3968, 10, 80, 0, 1278.60, 1722.00, 34.80, 4.71, CONCAT(@BASE+4, ':0 ', @BASE+5, ':0 ', @BASE+6, ':0')),
(@BASE+2, 'RuinsOfLordaeronSpawn2', 572, 3968, 3968, 10, 80, 5, 1295.13, 1586.44, 32.50, 1.57, CONCAT(@BASE+3, ':0')),
(@BASE+3, 'RuinsOfLordaeronGate2',  572, 3968, 3968, 10, 80, 0, 1293.50, 1610.00, 35.00, 1.57, CONCAT(@BASE+4, ':0 ', @BASE+5, ':0 ', @BASE+7, ':0')),
(@BASE+4, 'RuinsOfLordaeronTombW',  572, 3968, 3968, 10, 80, 0, 1258.00, 1666.00, 35.10, 0.00, CONCAT(@BASE+1, ':0 ', @BASE+3, ':0 ', @BASE+5, ':0 ', @BASE+6, ':0')),
(@BASE+5, 'RuinsOfLordaeronTombE',  572, 3968, 3968, 10, 80, 0, 1314.00, 1666.00, 38.10, 3.14, CONCAT(@BASE+1, ':0 ', @BASE+3, ':0 ', @BASE+4, ':0 ', @BASE+7, ':0')),
(@BASE+6, 'RuinsOfLordaeronBuffW',  572, 3968, 3968, 10, 80, 0, 1243.30, 1699.17, 35.40, 0.00, CONCAT(@BASE+1, ':0 ', @BASE+4, ':0')),
(@BASE+7, 'RuinsOfLordaeronBuffE',  572, 3968, 3968, 10, 80, 0, 1328.72, 1632.72, 35.40, 3.14, CONCAT(@BASE+3, ':0 ', @BASE+5, ':0'));

-- Dalaran Sewers (map 617): the pipes drop onto the floor round the raised middle (the waterfall, the buffs)
SET @BASE := (SELECT COALESCE(MAX(`id`), 0) + 1 FROM `creature_template_npcbot_wander_nodes`);

INSERT INTO `creature_template_npcbot_wander_nodes`(`id`, `name`, `mapid`, `zoneid`, `areaid`, `minlevel`, `maxlevel`, `flags`, `x`, `y`, `z`, `o`, `links`) VALUES
(@BASE+0, 'DalaranSewersSpawn1', 617, 4378, 4378, 10, 80, 3, 1218.01, 764.80, 14.73, 0.00, CONCAT(@BASE+1, ':0')),
(@BASE+1, 'DalaranSewersPipe1',  617, 4378, 4378, 10, 80, 0, 1249.40, 758.70, 17.00, 0.00, CONCAT(@BASE+4, ':0')),
(@BASE+2, 'DalaranSewersSpawn2', 617, 4378, 4378, 10, 80, 5, 1361.76, 817.34, 14.84, 3.14, CONCAT(@BASE+3, ':0')),
(@BASE+3, 'DalaranSewersPipe2',  617, 4378, 4378, 10, 80, 0, 1334.40, 823.20, 17.10, 3.14, CONCAT(@BASE+6, ':0')),
(@BASE+4, 'DalaranSewersW',      617, 4378, 4378, 10, 80, 0, 1250.68, 790.86, 3.70, 0.00, CONCAT(@BASE+5, ':0 ', @BASE+7, ':0 ', @BASE+8, ':0 ', @BASE+9, ':0')),
(@BASE+5, 'DalaranSewersS',      617, 4378, 4378, 10, 80, 0, 1290.44, 744.96, 3.70, 1.57, CONCAT(@BASE+4, ':0 ', @BASE+6, ':0 ', @BASE+9, ':0')),
(@BASE+6, 'DalaranSewersE',      617, 4378, 4378, 10, 80, 0, 1332.50, 790.90, 3.70, 3.14, CONCAT(@BASE+5, ':0 ', @BASE+7, ':0 ', @BASE+8, ':0 ', @BASE+9, ':0')),
(@BASE+7, 'DalaranSewersN',      617, 4378, 4378, 10, 80, 0, 1292.60, 837.07, 3.70, 4.71, CONCAT(@BASE+4, ':0 ', @BASE+6, ':0 ', @BASE+8, ':0')),
(@BASE+8, 'DalaranSewersBuffN',  617, 4378, 4378, 10, 80, 0, 1291.70, 813.42, 7.60, 4.71, CONCAT(@BASE+4, ':0 ', @BASE+6, ':0 ', @BASE+7, ':0')),
(@BASE+9, 'DalaranSewersBuffS',  617, 4378, 4378, 10, 80, 0, 1291.70, 768.91, 7.60, 1.57, CONCAT(@BASE+4, ':0 ', @BASE+5, ':0 ', @BASE+6, ':0'));

-- Ring of Valor (map 618): the elevators in the middle, the pillars round them, a buff on each side
SET @BASE := (SELECT COALESCE(MAX(`id`), 0) + 1 FROM `creature_template_npcbot_wander_nodes`);

INSERT INTO `creature_template_npcbot_wander_nodes`(`id`, `name`, `mapid`, `zoneid`, `areaid`, `minlevel`, `maxlevel`, `flags`, `x`, `y`, `z`, `o`, `links`) VALUES
(@BASE+0, 'RingOfValorSpawn1',  618, 4406, 4406, 10, 80, 3, 763.56, -274.00, 3.55, 4.71, CONCAT(@BASE+2, ':0')),
(@BASE+1, 'RingOfValorSpawn2',  618, 4406, 4406, 10, 80, 5, 763.93, -295.01, 3.56, 1.57, CONCAT(@BASE+3, ':0')),
(@BASE+2, 'RingOfValorCenter1', 618, 4406, 4406, 10, 80, 0, 763.50, -274.00, 28.80, 4.71, CONCAT(@BASE+3, ':0 ', @BASE+4, ':0 ', @BASE+5, ':0')),
(@BASE+3, 'RingOfValorCenter2', 618, 4406, 4406, 10, 80, 0, 763.50, -294.50, 28.80, 1.57, CONCAT(@BASE+2, ':0 ', @BASE+6, ':0 ', @BASE+7, ':0')),
(@BASE+4, 'RingOfValorNW',      618, 4406, 4406, 10, 80, 0, 745.00, -262.00, 28.50, 0.00, CONCAT(@BASE+2, ':0 ', @BASE+8, ':0')),
(@BASE+5, 'RingOfValorNE',      618, 4406, 4406, 10, 80, 0, 782.00, -262.00, 29.10, 3.14, CONCAT(@BASE+2, ':0 ', @BASE+9, ':0')),
(@BASE+6, 'RingOfValorSW',      618, 4406, 4406, 10, 80, 0, 745.00, -307.00, 28.50, 0.00, CONCAT(@BASE+3, ':0 ', @BASE+8, ':0')),
(@BASE+7, 'RingOfValorSE',      618, 4406, 4406, 10, 80, 0, 782.00, -307.00, 28.50, 3.14, CONCAT(@BASE+3, ':0 ', @BASE+9, ':0')),
(@BASE+8, 'RingOfValorBuffW',   618, 4406, 4406, 10, 80, 0, 735.60, -284.80, 28.80, 0.00, CONCAT(@BASE+4, ':0 ', @BASE+6, ':0')),
(@BASE+9, 'RingOfValorBuffE',   618, 4406, 4406, 10, 80, 0, 791.20, -284.80, 28.80, 3.14, CONCAT(@BASE+5, ':0 ', @BASE+7, ':0'));
