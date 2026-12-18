function(add_dependency target)
    target_include_directories(${target}
        PRIVATE
            ${CMAKE_CURRENT_SOURCE_DIR}/include
    )

    # To add a dependency:
    # 1. Add the package name to "dependencies" in vcpkg.json (e.g. "fmt")
    # 2. Find and link it below:
    #
    # find_package(fmt CONFIG REQUIRED)
    # target_link_libraries(${target}
    #     PRIVATE
    #         fmt::fmt
    # )
endfunction()
