function(add_sources target)
    set(HEADER_FILES
        include/header.hpp
    )
    set(SOURCE_FILES
        src/main.cpp
    )

    target_sources(${target}
        PRIVATE
            ${HEADER_FILES}
            ${SOURCE_FILES}
    )
endfunction()
