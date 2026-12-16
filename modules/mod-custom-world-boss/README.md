# mod-custom-world-boss

The custom world boss event of
[azerothcore_lua_scripts](https://github.com/ornfelt/azerothcore_lua_scripts)
(`lua/Acore_eventScripts/customWorldboss.lua`, by 55Honey) as a module of this fork, built only with
`-DWITH_LUA=1` (default off), which also clones [mod-ale](https://github.com/azerothcore/mod-ale), the
Lua engine, into `modules/mod-ale` (`LUA_ENGINE_REPOSITORY` and `LUA_ENGINE_REF`, a pin, in
`conf/dist/config.cmake`):

- `lua_scripts/customWorldboss.lua` - copied into the worldserver's `lua_scripts/` at build time
  (Windows: `build/bin/<config>/lua_scripts`) and on install;
- `data/sql/db-world/` - the creatures (bosses, adds, Chromie, Amber Haze), applied by the
  worldserver's updater as a module update;
- `src/` - an empty loader (the module has no C++ scripts).

In game (GM level 2+): `.startevent <encounter 1-7> <difficulty 1-10>` spawns Chromie next to you, her
gossip starts the fight (a party or a raid), `.stopevent` despawns her. The script keeps its scores in
the `ac_eluna` database (created by the script itself; the `acore` user needs privileges on it).

Without `WITH_LUA` neither mod-ale nor this module is built and their sql is not applied (creatures
applied by an earlier Lua build stay in the world database; `customWorldboss-down.sql` in
azerothcore_lua_scripts removes them).
