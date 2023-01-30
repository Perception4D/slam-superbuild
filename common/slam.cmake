option(USE_CUSTOM_SLAM "Whether to use default SLAM (downloaded from kitware) or not" OFF)
option(SLAM_PARAVIEW_PLUGIN "Whether to build a SLAM plugin paraview wrapping" OFF)
option(BUILD_SLAM_SHARED_LIBS "Build shared libs on slam (FORCE to OFF if paraview wrapping is activated)" ON)

set(BUILD_SHARED_LIBS ${BUILD_SLAM_SHARED_LIBS})

if (${SLAM_PARAVIEW_PLUGIN})
  set(PARAVIEW_BUILD_PATH "" CACHE PATH "PATH to Paraview build directory")
  # Build LidarSlam lib as STATIC in order to have a standalone LidarSlamPlugin
  set(BUILD_SHARED_LIBS OFF)
endif()

if (${USE_CUSTOM_SLAM})
  set(SLAM_SOURCE_PATH "" CACHE PATH "PATH to SLAM directory")
endif()

find_dependencies(SLAM
  DEPENDS Eigen3 PCL Ceres Nanoflann G2O Gtsam
)

set(download_step)
if (${USE_CUSTOM_SLAM})
  if (IS_DIRECTORY ${SLAM_SOURCE_PATH})
    set(download_step
      SOURCE_DIR ${SLAM_SOURCE_PATH}
      DOWNLOAD_COMMAND ""
    )
  else()
    message(FATAL_ERROR "SLAM path \"${SLAM_SOURCE_PATH}\" is not a valid directory.")
  endif()
else()
  set(download_step
    GIT_REPOSITORY https://gitlab.kitware.com/keu-computervision/slam.git
    GIT_TAG v1.6
    GIT_SHALLOW 1
  )
endif()

ExternalProject_Add(SLAM
  DEPENDS ${SLAM_DEPENDS}

  ${download_step}
  PREFIX ${PREFIX_DIR}

  CMAKE_ARGS
    -DEigen3_DIR:PATH=${Eigen3_INSTALL_DIR}
    -DPCL_DIR:PATH=${PCL_INSTALL_DIR}
    -Dnanoflann_DIR:PATH=${Nanoflann_INSTALL_DIR}
    -DCeres_DIR:PATH=${Ceres_INSTALL_DIR}
    -Dg2o_DIR:PATH=${G2O_INSTALL_DIR}
    -DGTSAM_DIR:PATH=${Gtsam_INSTALL_DIR}
    -DSLAM_PARAVIEW_PLUGIN:BOOL=${SLAM_PARAVIEW_PLUGIN}
    -DParaView_DIR:PATH=${PARAVIEW_BUILD_PATH}
    -DBUILD_SHARED_LIBS:BOOL=${BUILD_SHARED_LIBS}
    -DSLAM_INSTALL_INCLUDE_DIR:PATH=${CMAKE_INSTALL_PREFIX}/include
    -DSLAM_INSTALL_LIBRARY_DIR:PATH=${CMAKE_INSTALL_PREFIX}/lib
    ${GENERIC_PROJECTS_ARGS}
)