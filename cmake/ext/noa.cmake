message(STATUS "noa: fetching static dependency...")
list(APPEND CMAKE_MESSAGE_INDENT "   ")

if (TARGET noa::noa)
    message(STATUS "Target already exists: noa::noa")
else ()
    set(noa_REPOSITORY https://github.com/thomasfrosio/noa)
    set(noa_TAG 799992b8f32bf95da205d6ee4052a9fcd93704e3) # quinoa

    message(STATUS "Repository: ${noa_REPOSITORY}")
    message(STATUS "Git tag: ${noa_TAG}")

    include(FetchContent)

    # noa fetches FFTW3 and half at branch heads. FetchContent keeps the first declaration of a
    # name, so declaring them here, by commit, pins what noa builds against.
    FetchContent_Declare(
        FFTW3
        GIT_REPOSITORY https://github.com/thomasfrosio/fftw3
        GIT_TAG cde0ffececc6732b80d67dba18137321e91b0e6a # main
    )
    FetchContent_Declare(
        half
        GIT_REPOSITORY https://github.com/thomasfrosio/half-ieee754.git
        GIT_TAG 110e83c817c8fccec7958251c036285a4bf85d8f # master
    )

    FetchContent_Declare(
        noa
        GIT_REPOSITORY ${noa_REPOSITORY}
        GIT_TAG ${noa_TAG}
    )

    set(NOA_ENABLE_CPU ON)
    set(NOA_CPU_OPENMP ON)
    set(NOA_CPU_FFTW3_MULTITHREADED ON)
    set(NOA_CPU_FFTW3_STATIC ON)
    set(NOA_ENABLE_CUDA ${QN_ENABLE_CUDA})
    set(NOA_CUDA_STATIC OFF)
    set(NOA_ERROR_POLICY 2)
    set(NOA_ENABLE_WARNINGS ON)
    set(NOA_ENABLE_WARNINGS_AS_ERRORS OFF)
    set(NOA_ENABLE_TIFF ON)
    set(NOA_BUILD_TESTS OFF)
    set(NOA_BUILD_BENCHMARKS OFF)
    FetchContent_MakeAvailable(noa)

    message(STATUS "New imported target available: noa::noa")
endif ()

list(POP_BACK CMAKE_MESSAGE_INDENT)
message(STATUS "noa: fetching static dependency... done")
