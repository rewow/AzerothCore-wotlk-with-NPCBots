# Fork: the mod-ale clone of WITH_LUA (conf/dist/config.cmake). This repo does not track
# modules/mod-ale: the first configure clones LUA_ENGINE_REPOSITORY into it, and with LUA_ENGINE_REF
# (a commit, tag or branch) set every configure puts the clone there, fetching its origin first when
# the clone does not know the ref. An empty LUA_ENGINE_REF leaves the clone as it is (pulled by
# hand). A clone of another repository is built as it is, with a warning.

# The URL without credentials, a trailing .git or slash, lowercase: two spellings of one remote
function(NormalizeLuaEngineUrl url variable)
  string(REGEX REPLACE "://[^/@]*@" "://" url "${url}")
  string(REGEX REPLACE "(\\.git)?/*$" "" url "${url}")
  string(TOLOWER "${url}" url)
  set(${variable} "${url}" PARENT_SCOPE)
endfunction()

# git in the clone: result code and trimmed output (stderr dropped)
function(LuaEngineGit result output)
  execute_process(
    COMMAND "${GIT_EXECUTABLE}" -C "${LUA_ENGINE_DIR}" ${ARGN}
    RESULT_VARIABLE git_result
    OUTPUT_VARIABLE git_output
    OUTPUT_STRIP_TRAILING_WHITESPACE
    ERROR_QUIET)
  set(${result} ${git_result} PARENT_SCOPE)
  set(${output} "${git_output}" PARENT_SCOPE)
endfunction()

function(PrepareLuaEngine)
  find_package(Git REQUIRED)
  if(NOT EXISTS "${LUA_ENGINE_DIR}")
    message(STATUS "WITH_LUA: cloning ${LUA_ENGINE_REPOSITORY} into modules/mod-ale")
    execute_process(
      COMMAND "${GIT_EXECUTABLE}" clone --quiet "${LUA_ENGINE_REPOSITORY}" "${LUA_ENGINE_DIR}"
      RESULT_VARIABLE clone_result)
    if(NOT clone_result EQUAL 0)
      message(FATAL_ERROR "WITH_LUA: cloning mod-ale failed (${clone_result}) - clone it into "
                          "modules/mod-ale by hand, or configure with -DWITH_LUA=0")
    endif()
  else()
    # the clone's origin is compared, never printed (a remote may carry a token)
    LuaEngineGit(remote_result origin_url remote get-url origin)
    NormalizeLuaEngineUrl("${origin_url}" origin_url)
    NormalizeLuaEngineUrl("${LUA_ENGINE_REPOSITORY}" wanted_url)
    if(NOT remote_result EQUAL 0 OR NOT origin_url STREQUAL wanted_url)
      message(WARNING "WITH_LUA: modules/mod-ale is not a clone of LUA_ENGINE_REPOSITORY "
                      "(${LUA_ENGINE_REPOSITORY}): it is built as it is, LUA_ENGINE_REF not applied. "
                      "Point its origin there (git -C modules/mod-ale remote set-url origin <url>, "
                      "then fetch) or delete it to clone it again.")
      return()
    endif()
  endif()

  if(NOT LUA_ENGINE_REF)
    return()
  endif()
  LuaEngineGit(ref_result wanted rev-parse --verify --quiet "${LUA_ENGINE_REF}^{commit}")
  if(NOT ref_result EQUAL 0)
    LuaEngineGit(fetch_result fetch_output fetch --quiet origin)
    LuaEngineGit(ref_result wanted rev-parse --verify --quiet "${LUA_ENGINE_REF}^{commit}")
    if(NOT ref_result EQUAL 0)
      message(FATAL_ERROR "WITH_LUA: LUA_ENGINE_REF '${LUA_ENGINE_REF}' is not in modules/mod-ale, "
                          "not even after a fetch of its origin")
    endif()
  endif()
  LuaEngineGit(head_result head rev-parse HEAD)
  if(head STREQUAL wanted)
    return()
  endif()
  LuaEngineGit(checkout_result checkout_output checkout --quiet "${LUA_ENGINE_REF}")
  if(NOT checkout_result EQUAL 0)
    message(FATAL_ERROR "WITH_LUA: modules/mod-ale cannot check out LUA_ENGINE_REF "
                        "'${LUA_ENGINE_REF}' (local changes in the clone?)")
  endif()
  message(STATUS "WITH_LUA: modules/mod-ale checked out at LUA_ENGINE_REF ${LUA_ENGINE_REF}")
endfunction()
