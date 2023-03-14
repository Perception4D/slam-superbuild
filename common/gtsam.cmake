option(INSTALL_Gtsam "Whether to use system Gtsam or to install one" OFF)

if (${INSTALL_Gtsam})
  find_dependencies(Gtsam
    DEPENDS Eigen3 Boost
  )

  ExternalProject_Add(Gtsam
    DEPENDS ${Gtsam_DEPENDS}

    GIT_REPOSITORY https://github.com/borglab/gtsam
    GIT_TAG 4.2a8 # Warning : this version is not compatible with
                  # old gcc version (e.g. Ubuntu 16 default gcc)
    GIT_SHALLOW 1
    PREFIX ${PREFIX_DIR}
    PATCH_COMMAND ${gtsam_patch_command}

    CMAKE_ARGS
      -DGTSAM_USE_SYSTEM_EIGEN:BOOL=ON
      -DEIGEN3_INCLUDE_DIR:PATH=${CMAKE_INSTALL_PREFIX}/include/eigen3/
      -DGTSAM_BUILD_TESTS:BOOL=OFF
      -DGTSAM_BUILD_EXAMPLES_ALWAYS:BOOL=OFF
      -DGTSAM_UNSTABLE_BUILD_PYTHON:BOOL=OFF
      -DGTSAM_BUILD_UNSTABLE:BOOL=OFF
      -DGTSAM_INSTALL_MATLAB_TOOLBOX:BOOL=OFF
      -DGTSAM_WITH_TBB:BOOL=OFF
      -DGTSAM_DISABLE_NEW_TIMERS:BOOL=OFF
      -DBoost_USE_STATIC_LIBS:BOOL=${boost_use_static}
      -DBoost_DIR:PATH=${Boost_DIR}
      # Pb of metis dep at packaging
      # see https://github.com/borglab/gtsam/issues/380 for more details
      # Next param disables metis use
      # Warning : graph optimization might be slower than with metis
      -DGTSAM_SUPPORT_NESTED_DISSECTION=OFF
      ${GENERIC_PROJECTS_ARGS}
  )

  set(Gtsam_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/lib/cmake/GTSAM")

  if(MSVC)
    reset_patches_step(Gtsam)
    add_patch_command_step(Gtsam ninja-windows-compatibility)
  endif()
endif()
