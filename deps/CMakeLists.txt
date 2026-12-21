# EXCLUDE_FROM_ALL: only build the targets something links to (no glewinfo, glew_s, glm.dll...).
set(GLEW_CUSTOM_OUTPUT_DIRS ON) # keep glew from overriding CMAKE_RUNTIME_OUTPUT_DIRECTORY
add_subdirectory(glew/build/cmake EXCLUDE_FROM_ALL)
add_subdirectory(glm EXCLUDE_FROM_ALL)
add_subdirectory(SDL EXCLUDE_FROM_ALL)
add_subdirectory(SDL_image EXCLUDE_FROM_ALL)

# glew's CMake sets its header path with include_directories(), which only applies inside
# its own directory. Attach it to the target so linking glew is enough to find GL/glew.h.
target_include_directories(glew INTERFACE $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/glew/include>)

# One target that carries every third-party dependency of the engine.
add_library(gengine-deps INTERFACE)
add_library(gengine::deps ALIAS gengine-deps)
target_link_libraries(gengine-deps INTERFACE
    SDL3::SDL3
    SDL3_image::SDL3_image
    glew
    glm::glm-header-only
)
