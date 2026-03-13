vcpkg_check_linkage(ONLY_STATIC_LIBRARY) # On Windows only static builds are supported.

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO owncloud/libre-graph-api-cpp-qt-client
    REF "v${VERSION}"
    SHA512 1e7a190abb92c9f3a5d4de8f6c1c3b8c2f8bd2c037e104fc869db8c6eab40eb878e51a627946cdf944ad768db31969e9776d14df3590e30ca3a2be5de0c722b5
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}/client"
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
    PACKAGE_NAME "LibreGraphAPI"
    CONFIG_PATH "lib/cmake/LibreGraphAPI"
)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")