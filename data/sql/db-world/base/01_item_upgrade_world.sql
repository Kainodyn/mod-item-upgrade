-- ---------------------------------------------------------------------------
-- mod-item-upgrade : world rows (WORLD database)
--
-- 1. NamdalNode: no power tokens (83050-83054). Their item_template,
--    item_template_locale and item_dbc rows from earlier versions are removed.
-- 2. The upgrade master of the former versions (NPC, script npc_item_upgrade)
--    is gone: its spawns and template are removed, found by that script name
--    only. Nothing happens on a server that never had it.
--
-- Idempotent: replayable without creating duplicates.
-- ---------------------------------------------------------------------------

SET NAMES utf8mb4;

-- --- Power tokens ----------------------------------------------------------
-- NamdalNode: no tokens. Rows left by an earlier version are removed.
DELETE FROM `item_template` WHERE `entry` BETWEEN 83050 AND 83054;
DELETE FROM `item_template_locale` WHERE `ID` BETWEEN 83050 AND 83054;
DELETE FROM `item_dbc` WHERE `ID` BETWEEN 83050 AND 83054;

-- --- Former upgrade master ---------------------------------------------------
DELETE FROM `creature` WHERE `id` IN (SELECT `entry` FROM `creature_template` WHERE `ScriptName` = 'npc_item_upgrade');
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (SELECT `entry` FROM `creature_template` WHERE `ScriptName` = 'npc_item_upgrade');
DELETE FROM `creature_template` WHERE `ScriptName` = 'npc_item_upgrade';
