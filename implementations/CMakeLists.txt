# Each domain directory is controlled by its matching DS_GROUP_* option in
# the root CMakeLists.txt.

if(DS_GROUP_LINEAR)
    add_subdirectory(linear)
endif()

if(DS_GROUP_TREES)
    add_subdirectory(trees)
endif()

if(DS_GROUP_HEAPS)
    add_subdirectory(heaps)
endif()

if(DS_GROUP_HASHING)
    add_subdirectory(hashing)
endif()

if(DS_GROUP_GRAPHS)
    add_subdirectory(graphs)
endif()

if(DS_GROUP_STRINGS)
    add_subdirectory(strings)
endif()

if(DS_GROUP_SPATIAL)
    add_subdirectory(spatial)
endif()

if(DS_GROUP_PROBABILISTIC)
    add_subdirectory(probabilistic)
endif()

if(DS_GROUP_CACHES)
    add_subdirectory(caches)
endif()

if(DS_GROUP_CONCURRENT)
    add_subdirectory(concurrent)
endif()

if(DS_GROUP_STORAGE)
    add_subdirectory(storage)
endif()

if(DS_GROUP_SUCCINCT)
    add_subdirectory(succinct)
endif()

if(DS_GROUP_PERSISTENT)
    add_subdirectory(persistent)
endif()

if(DS_GROUP_DISTRIBUTED)
    add_subdirectory(distributed)
endif()
