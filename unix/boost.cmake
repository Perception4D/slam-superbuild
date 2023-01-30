option(INSTALL_Boost "Whether to use system boost or to install one" OFF)

if (${INSTALL_Boost})
  set(boost_use_static OFF)

  set(boost_required_lib
    # The following are for pcl
    system
    filesystem
    program_options
    # The following are for gtsam
    serialization
    timer
    regex
    # The following are for liblas
    thread
    iostreams
    chrono
    date_time
    atomic)

  set(boost_git_submodule_path ${boost_required_lib})
  list(TRANSFORM boost_git_submodule_path PREPEND "libs/")
  list(APPEND boost_git_submodule_path
    tools/build # contain the b2 executable, needed to build boost
    tools/boost_install # contain all the install rules of boost

    # Filesystem depedencies
    libs/assert
    libs/atomic
    libs/core
    libs/container_hash
    libs/detail
    libs/io
    libs/iterator
    libs/range
    libs/smart_ptr
    libs/static_assert
    libs/type_traits

    libs/config # library needed to configure boost
    libs/headers # fake library, but needed for header-only library
  )

  set(boost_options ${boost_required_lib})
  list(TRANSFORM boost_options PREPEND --with-)
  list(APPEND boost_options
    --prefix=${CMAKE_INSTALL_PREFIX}
  )

  if (${boost_use_static})
    list(APPEND boost_options link=static)
  else()
    list(APPEND boost_options link=shared)
  endif()

  ExternalProject_Add(Boost

    GIT_REPOSITORY https://github.com/boostorg/boost.git
    GIT_TAG boost-1.76.0
    GIT_SHALLOW 1
    PREFIX ${PREFIX_DIR}
    LOG_DOWNLOAD ON
    LOG_INSTALL ON
    GIT_SUBMODULES ${boost_git_submodule_path}

    BUILD_IN_SOURCE True # needed as Boost is meant to be built in source
    
    CONFIGURE_COMMAND
      <SOURCE_DIR>/bootstrap.sh --prefix=${CMAKE_INSTALL_PREFIX}
    BUILD_COMMAND
      <SOURCE_DIR>/b2 ${boost_options}
    INSTALL_COMMAND
      <SOURCE_DIR>/b2 ${boost_options} install
  )

  set(Boost_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/lib/cmake/Boost-1.76.0")
endif()