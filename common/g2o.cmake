option(INSTALL_G2O "Whether to use system G2O or to install one" OFF)

if (${INSTALL_G2O})
  find_dependencies(G2O
    DEPENDS Eigen3 Ceres
  )

  ExternalProject_Add(G2O
    DEPENDS ${G2O_DEPENDS}

    GIT_REPOSITORY https://github.com/RainerKuemmerle/g2o
    GIT_TAG 20230223_git
    GIT_SHALLOW 1
    PREFIX ${PREFIX_DIR}

    CMAKE_ARGS
      -DG2O_USE_OPENGL:BOOL=OFF
      -DG2O_USE_VENDORED_CERES:BOOL=OFF
      -DG2O_BUILD_APPS:BOOL=OFF
      -DCeres_DIR:FILEPATH=${Ceres_INSTALL_DIR}
      -DEigen3_DIR:FILEPATH=${Eigen3_INSTALL_DIR}
      -DG2O_BUILD_EXAMPLES:BOOL=OFF
      ${GENERIC_PROJECTS_ARGS}
  )

  set(G2O_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/lib/cmake/g2o")
endif()
