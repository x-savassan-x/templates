function(setup_compiler target)
    target_compile_features(${target} PRIVATE cxx_std_20)
    set_target_properties(${target} PROPERTIES CXX_EXTENSIONS OFF)

    target_compile_options(${target}
        PRIVATE
            -Wall                       # Enable common warnings
            -Wextra                     # Enable additional warnings
            -Wpedantic                  # Enforce stricter ISO C++ conformance

            -Wnull-dereference          # Warn on possible null pointer dereferences
            -Wunused                    # Warn on unused variables, parameters, functions, etc.
            -Wswitch-enum               # Warn when enum cases are missing from switch statements
            -Wimplicit-fallthrough      # Warn on implicit switch-case fallthrough

            -Wnon-virtual-dtor          # Warn when a polymorphic class has a non-virtual destructor
            -Woverloaded-virtual        # Warn when a derived function hides a virtual base function
            -Wshadow                    # Warn when a declaration shadows another declaration

            -Wconversion                # Warn on implicit conversions that may change a value
            -Wsign-conversion           # Warn on implicit conversions between signed and unsigned types
            -Wdouble-promotion          # Warn when float is implicitly promoted to double

            -Wold-style-cast            # Warn on C-style casts
            -Wcast-align                # Warn on casts that may increase alignment requirements

            -Wformat=2                  # Enable stricter printf/scanf format checks
    )
endfunction()
