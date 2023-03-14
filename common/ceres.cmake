option(INSTALL_Ceres "Whether to use system Ceres or to install one" ON)

if (${INSTALL_Ceres})
  find_dependencies(Ceres
    DEPENDS Boost Eigen3 Glog
  )

  if (WIN32)
    set(extra_cxx_flags "/MD")
  endif()

  ExternalProject_Add(Ceres
    DEPENDS ${Ceres_DEPENDS}

    GIT_REPOSITORY https://github.com/ceres-solver/ceres-solver
    GIT_TAG 2.1.0 # Warning : this version is not compatible with
                  # old gcc version (e.g. Ubuntu 16 default gcc)
    GIT_SHALLOW 1
    PREFIX ${PREFIX_DIR}

    CMAKE_ARGS
      -DBUILD_EXAMPLES:BOOL=OFF
      -DBUILD_TESTING:BOOL=OFF
      -DEigen3_DIR:PATH=${Eigen3_INSTALL_DIR}
      -Dglog_DIR:PATH=${Glog_INSTALL_DIR}
      ${GENERIC_PROJECTS_ARGS}
      -DCMAKE_CXX_FLAGS="${CMAKE_CXX_FLAGS} ${extra_cxx_flags}"
  )

  set(Ceres_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/lib/cmake/Ceres")
endif()
