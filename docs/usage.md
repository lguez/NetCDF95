# Usage

## In the source code of the consumer program

The name of the module that you must use in your Fortran program is
`netcdf95`. For example:

```Fortran
use netcdf95, only: nf95_open, nf95_nowrite, nf95_inq_varid, nf95_gw_var, &
	nf95_close
```

## Building the consumer program with CMake

If your program using NetCDF95 is built with CMake, then add the
following lines to the file `CMakeLists.txt` for your program:

```cmake
find_package(NetCDF95 CONFIG REQUIRED)
target_link_libraries(my_program PRIVATE NetCDF95::netcdf95)
```

(replacing `my_program` by the actual name of the CMake target for
your program).

### With NetCDF95 installed from conda-forge

You have to compile your consumer program with gfortran version
$\ge$ 15. If you do not have this compiler, you can also install it
with conda/mamba/pixi : the name of the package is gfortran. Activate
your conda environment before running CMake for your consumer program,
and CMake should then automatically find the location of NetCDF95.

### With NetCDF95 compiled from source

If you installed NetCDF95 in `~/.local` then CMake for your consumer
program should also automatically find the location of NetCDF95.

If you installed NetCDF95 in a directory other than `~/.local` then,
when you run CMake for your consumer program, you may need to add the
option `-DCMAKE_PREFIX_PATH=$netcdf95_install_dir`, where
`$netcdf95_install_dir` is the name of the directory where you
installed NetCDF95.

## Building the consumer program without CMake

### With NetCDF95 installed from conda-forge

You have to compile your consumer program with gfortran version
$\ge$ 15. If you do not have this compiler, you can also install it
with conda/mamba/pixi : the name of the package is gfortran. Activate
the conda environment/pixi workspace containing NetCDF95. Take into
account that your program will require `netcdf95.mod` at compile time
and `libnetcdf95.a` at link time. The options you will need to add
are:

```shell
-I$CONDA_PREFIX/include
```

at compile time and:

```shell
-L$CONDA_PREFIX/lib -lnetcdf95 -Wl,-rpath=$CONDA_PREFIX/lib
```

at link time. (The `-Wl` option is not needed if you have used the
compiler from conda-forge.)

### With NetCDF95 compiled from source

Take into account that your program will require `netcdf95.mod` (and
possibly other `.mod` files produced by compilation of NetCDF95) at
compile time and `libnetcdf95.a` at link time. Note that NetCDF95 uses
the Fortran 90 NetCDF interface, so you must keep the options you
would use for direct access to the Fortran 90 NetCDF interface. For
most compilers, the options you will need to add are:

```shell
-I$netcdf95_install_dir/include
```

at compile time and:

```shell
-L$netcdf95_install_dir/lib -L$netcdf90_lib_dir -lnetcdf95 -lnetcdff -lnetcdf
```

at link time, where `$netcdf95_install_dir` is the directory where you
installed NetCDF95 (the one you specified after
`-DCMAKE_INSTALL_PREFIX=`) and `$netcdf90_lib_dir` is the directory
where the Fortran 90 NetCDF library is installed.
