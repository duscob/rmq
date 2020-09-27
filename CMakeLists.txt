option(rmqrmm_build_tests "Build all of rmqrmm's tests." ON)

option(rmqrmm_build_tools "Build all of rmqrmm's tools." ON)

option(rmqrmm_build_benchmarks "Build all of rmqrmm's benchmarks." ON)


cmake_minimum_required(VERSION 3.0)


#Project Information
project(rmqrmm)


#Global Setup
set(CMAKE_CXX_STANDARD 11)


# Set common include folder for module
set(COMMON_INCLUDES
        ${PROJECT_SOURCE_DIR}/include
        ${CMAKE_INSTALL_PREFIX}/include
        ${CMAKE_PREFIX_PATH}/include)

include_directories(${COMMON_INCLUDES})


set(SOURCE_FILES
        ${PROJECT_SOURCE_DIR}/include/rmqrmm/Basic_rmq.h
        ${PROJECT_SOURCE_DIR}/src/Basic_rmq.cpp
        ${PROJECT_SOURCE_DIR}/include/rmqrmm/RMQRMM64.h
        ${PROJECT_SOURCE_DIR}/src/RMQRMM64.cpp)

add_library(rmqrmm ${SOURCE_FILES})


if (rmqrmm_build_tests)
    enable_testing()

    add_executable(rmqrmmBP test/rmqrmmBP.cpp)
    target_link_libraries(rmqrmmBP LINK_PUBLIC rmqrmm)
endif ()