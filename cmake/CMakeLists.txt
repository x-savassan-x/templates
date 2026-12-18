cmake_minimum_required(VERSION 4.0)

project(ProjectName
    VERSION 0.1.0
    LANGUAGES C CXX
)


set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)


add_executable(${PROJECT_NAME})

list(APPEND CMAKE_MODULE_PATH ${CMAKE_CURRENT_SOURCE_DIR}/cmake)
include(SourceConfig)
add_sources(${PROJECT_NAME})
include(Dependency)
add_dependency(${PROJECT_NAME})
include(CompilerConfig)
setup_compiler(${PROJECT_NAME})