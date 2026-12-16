# Included by modules/CMakeLists.txt (only with WITH_LUA, conf/dist/config.cmake): the custom world
# boss's Lua script into the worldserver's lua_scripts/ (ALE.ScriptPath), where modules/CMakeLists.txt
# puts mod-ale's extensions - copied when it changed at every build of the modules, and installed.
set(CUSTOM_WORLD_BOSS_LUA_DIR "${CMAKE_SOURCE_DIR}/modules/mod-custom-world-boss/lua_scripts")

if(WIN32)
  add_custom_target(mod_custom_world_boss_lua
    COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_BINARY_DIR}/bin/$<CONFIG>/lua_scripts"
    COMMAND ${CMAKE_COMMAND} -E copy_if_different "${CUSTOM_WORLD_BOSS_LUA_DIR}/customWorldboss.lua"
            "${CMAKE_BINARY_DIR}/bin/$<CONFIG>/lua_scripts/"
    COMMENT "mod-custom-world-boss: lua_scripts/customWorldboss.lua")
  set_target_properties(mod_custom_world_boss_lua PROPERTIES FOLDER "modules")
  add_dependencies(modules mod_custom_world_boss_lua)
endif()

install(DIRECTORY "${CUSTOM_WORLD_BOSS_LUA_DIR}/" DESTINATION "${CMAKE_INSTALL_PREFIX}/bin/lua_scripts")
