cmake_minimum_required(VERSION 3.16)



set(sources
    ${PROJ_DIR}/middleware/utility_flash_ecc_fault/flash_ecc_fault.c
    ${PROJ_DIR}/middleware/utility_flash_ecc_fault/flash_ecc_fault_asm.S
)
set(includes
    ${PROJ_DIR}/middleware/utility_flash_ecc_fault
)
set(priIncludes
)

add_library(UTILITY_FLASH_ECC_FAULT STATIC ${sources})

target_include_directories(UTILITY_FLASH_ECC_FAULT PUBLIC ${includes})


target_include_directories(UTILITY_FLASH_ECC_FAULT PRIVATE ${priIncludes})
configcore(UTILITY_FLASH_ECC_FAULT ${CMAKE_SOURCE_DIR})

target_compile_definitions(UTILITY_FLASH_ECC_FAULT PUBLIC
    YTM32B1MC0
    CPU_YTM32B1MC0
)
target_compile_options(UTILITY_FLASH_ECC_FAULT PUBLIC
    -fdiagnostics-color=always
)



target_link_libraries(UTILITY_FLASH_ECC_FAULT
    GENERATED_CONFIG_TARGET
    GENERATED_SDK_TARGET
)
