/*
 * The custom world boss is a Lua script (lua_scripts/customWorldboss.lua, run by mod-ale) and the
 * creatures of data/sql/db-world - no C++ scripts. The static module loader calls the Add...Scripts()
 * function of every module, so this module has an empty one.
 */

void Addmod_custom_world_bossScripts()
{
}
