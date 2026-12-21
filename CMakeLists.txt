# Works with 3.19+, and uses the newer policy behavior of every CMake up to 3.28.
cmake_minimum_required(VERSION 3.19...3.28)
project(gengine LANGUAGES C CXX)

# Put the executable and every DLL it loads (SDL3, SDL3_image, glew) in one folder so it
# runs without copying DLLs around. Multi-config generators (Visual Studio) add a
# per-configuration subfolder: bin/Debug, bin/Release.
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${PROJECT_SOURCE_DIR}/bin)

add_subdirectory(deps)
add_subdirectory(graphic-stuff)
