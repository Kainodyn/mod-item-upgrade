# mod-item-upgrade

**WORK IN PROGRESS**

An AzerothCore module (WotLK 3.3.5a) that lets players raise the stats of their gear rank by rank, for gold and tokens, in a window.

## NamdalNode branch `classless`

This branch changes these things against `main`:

- **No tokens.** Stat ranks and the weapon damage and speed tracks cost gold only. The five power
  tokens (83050-83054) are gone from the database, so the client needs no `Item.dbc` patch.
- **Gold from the item level.** All ranks of one stat together cost
  `StatGold x (item level / 284) ^ 2`, 10 000 gold at item level 284, and each rank costs 5 % more
  than the one before. The weapon tracks work the same way from `WeaponDamageGold` (10 000) and
  `WeaponSpeedGold` (15 000), each in 20 small ranks: damage +1.25 % per rank up to +25 %, swing
  time -1.5 % per rank down to -30 %. Everything is set in `mod_item_upgrade.conf` under
  `ItemUpgrade.ItemLevelPricing`; `ItemUpgrade.ItemLevelPricing = 0` brings back the table prices.
- **Player level as a floor.** An item is priced at least at its owner's level
  (`ItemUpgrade.ItemLevelPricing.PlayerLevelFloor`), so starting gear at item level 1 does not stay
  almost free. The lowest price of a rank is 1 copper (`MinCopper`).
- **Several ranks in one purchase.** Each line of the window has +/-, the mouse wheel and a bar to
  drag; the cost shown is the sum of the chosen ranks, and the server takes them all or none
  (`.item_upgrade upgrade ... 7:5,dmg:2`, lines `#RANKS` in `item_upgrade_addon.cpp`).
- **DragonUI as host.** Without ForeverUI, the Progression window is hosted by DragonUI
  (`Kainodyn/DragonUI`, branch `classless`, `DragonUI.ProgressionHost`): a Progression button in its
  micro menu, and each ForeverUI art piece drawn with DragonUI's equivalent (`DUI_NOMS` in
  `ItemUpgrade_Client.lua`). Without either host, the old window and minimap button remain.

| Item level | Rank 1 | Ranks 1-3 | Rank 20 | All 20 ranks |
|---|---|---|---|---|
| 13 (level 10) | 63s | 1g 99s | 1g 60s | 21g |
| 43 (level 40) | 6g 93s | 21g 85s | 17g 52s | 229g |
| 115 (level 70 blue) | 49g 59s | 156g | 125g | 1 639g |
| 187 (level 80 blue) | 131g | 414g | 331g | 4 336g |
| 284 | 302g | 953g | 764g | 10 000g |

## Key features

- Up to 20 ranks on 41 stats, bought one by one or several at once.
- Weapons get two tracks of their own: damage and swing speed.
- Five power tokens, on top of the gold price.
- Looted, bought, crafted or won items can arrive already upgraded.
- Prices, gains, allowed items and stats all in database tables.
- Texts in English, French, German, Spanish and Russian.

## Dependencies

| Dependency | For |
|---|---|
| [AzerothCore](https://github.com/azerothcore/azerothcore-wotlk) (WotLK 3.3.5a) | the server |
| [mod-ale](https://github.com/azerothcore/mod-ale) | the window, the only way to upgrade |
| [AIO](https://github.com/Rochet2/AIO) | the window (version 1.75 or later): `AIO_Server` in `lua_scripts`, and the `AIO_Client` addon on every client |
| [mod-forever-ui](https://github.com/Adrestie/mod-forever-ui) | optional: the window becomes a tab of its Progression window |

## How to install

1. Download `installer.exe` from the [WoW-mods-installer releases](https://github.com/Adrestie/WoW-mods-installer/releases).
2. Stop the worldserver and close the game.
3. Run `installer.exe`, give it this folder and the folders it asks for, click **Check**, then **Install**.
4. Rebuild the worldserver. On its next start, the core applies the module's SQL.
5. The installer writes the tokens into `Data\patch-Z.MPQ`: give that archive to the other players.

## How to update

Same steps with the new version's folder, choosing **Update** instead of **Install**. Every upgrade bought, the tuning tables, and your `mod_item_upgrade.conf` settings are kept. Rebuild the worldserver.

## How to uninstall

Same steps, choosing **Remove**. Everything goes, database included: every upgrade bought is lost. Rebuild the worldserver.

## Credits

- [silviu20092/mod-item-upgrade](https://github.com/silviu20092/mod-item-upgrade), the original module this one forks: the whole upgrade system comes from it.

## Configuration

`mod_item_upgrade.conf` sets:

- the module on or off, and the stats that can be upgraded;
- random upgrades: their chance, how many stats and ranks, and when they happen (buying, looting, winning a roll, quest rewards, crafting);
- the weapon damage and swing speed tracks: their gains, tokens and gold price;
- how upgraded items are sent to the clients.

## Commands

| Command | |
|---|---|
| `/iu` | opens the window (also `/amelioration`, `/ameliorer`) |
| `.item_upgrade list [name]` | the upgrades on a player's equipped items |
| `.item_upgrade lock` | administrator: locks upgrades while tables are edited |
| `.item_upgrade reload` | administrator: reloads the tables and releases the lock |
