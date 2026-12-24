help([[
  This module loads libraries required for building and running GFS UTILS 
  on the NOAA RDHPC machine Gaea C7 using Intel oneAPI-2025.3.1.
]])

whatis([===[Loads libraries needed for building the GFS utilities on Gaea C7 ]===])

unload("cray-mpich/9.2.0")

local root = "/ncrc/proj/epic/spack-stack/c7/spack-stack-2.1.1/envs/ue-oneapi-2025.3.1/modules"

-- higher priority = searched first; all are ahead of system (unprioritized) paths
prepend_path{"MODULEPATH", pathJoin(root, "cray-mpich/9.2.0/intel-oneapi-compilers/2025.3.1"), priority=150}
prepend_path{"MODULEPATH", pathJoin(root, "cray-mpich/9.2.0/gcc/16.1.0"), priority=140}
prepend_path{"MODULEPATH", pathJoin(root, "intel-oneapi-compilers/2025.3.1"), priority=130}
prepend_path{"MODULEPATH", pathJoin(root, "gcc/16.1.0"), priority=120}
prepend_path{"MODULEPATH", pathJoin(root, "Core"), priority=110}

stack_oneapi_ver=os.getenv("stack_oneapi_ver") or "2025.3.1"
load(pathJoin("stack-intel-oneapi-compilers", stack_oneapi_ver))

stack_cray_mpich_ver=os.getenv("stack_cray_mpich_ver") or "9.2.0"
load(pathJoin("stack-cray-mpich", stack_cray_mpich_ver))

load("gfsutils_common")
load("nccmp/1.9.0.1")

-- unload system wgrib2 and manually set wgrib2_ROOT to spack-stack-2.1.1 version
unload("wgrib2/3.8.0")
setenv("wgrib2_ROOT", "/autofs/ncrc-svm1_proj/epic/spack-stack/c7/spack-stack-2.1.1/envs/ue-oneapi-2025.3.1/install/__spack_path_placeholder__/__spack_path_placeholder__/__spack_path_placeholder__/__spack_path_placeholder__/intel-oneapi-compilers/2025.3.1/wgrib2-3.8.0-55o4gzt")

setenv("CC","icx")
setenv("CXX","icpx")
setenv("FC","ifx")
setenv("CMAKE_Platform","gaeac7.intel")
