file(GLOB_RECURSE GRAPHIC_STUFF_SOURCES CONFIGURE_DEPENDS
    ${CMAKE_CURRENT_SOURCE_DIR}/*.cpp
    ${CMAKE_CURRENT_SOURCE_DIR}/*.h
)

# Absolute path of Res/, baked into path_config.h.
set(RESOURCE_DIR ${PROJECT_SOURCE_DIR}/Res)
configure_file(path_config.h.in ${CMAKE_CURRENT_BINARY_DIR}/generated/path_config.h @ONLY)

add_executable(graphic-stuff ${GRAPHIC_STUFF_SOURCES})

target_compile_features(graphic-stuff PRIVATE cxx_std_17)
set_target_properties(graphic-stuff PROPERTIES CXX_EXTENSIONS OFF)

target_include_directories(graphic-stuff PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${CMAKE_CURRENT_SOURCE_DIR}/include
    ${CMAKE_CURRENT_BINARY_DIR}/generated
)

target_link_libraries(graphic-stuff PRIVATE gengine::deps)
