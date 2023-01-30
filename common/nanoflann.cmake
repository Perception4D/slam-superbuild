option(INSTALL_Nanoflann "Whether to use system Nanoflann or to install one" ON)

if (${INSTALL_Nanoflann})
  find_dependencies(Nanoflann
    DEPENDS Eigen3
  )

  ExternalProject_Add(Nanoflann
    DEPENDS ${Nanoflann_DEPENDS}

    GIT_REPOSITORY https://github.com/jlblancoc/nanoflann
    GIT_TAG v1.4.2
    GIT_SHALLOW 1
    PREFIX ${PREFIX_DIR}

    CMAKE_ARGS
      -DNANOFLANN_BUILD_TESTS:BOOL=OFF
      -DNANOFLANN_BUILD_EXAMPLES:BOOL=OFF
      -DEigen3_DIR:PATH=${Eigen3_INSTALL_DIR}
      ${GENERIC_PROJECTS_ARGS}
  )

  set(Nanoflann_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/share/nanoflann/cmake")
endif()
