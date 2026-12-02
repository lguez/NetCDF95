# Installation

## With conda, mamba or pixi

Note that NetCDF95 was built in conda-forge with Gfortran version 15,
so you cannot use another compiler than Gfortran for your consumer
program, and it must be version $\ge$ 15 of Gfortran (for
compatibility of the `.mod` file). Note also that NetCDF95 was built
with optimization options. If you want another compiler or other
compilation options, you need to compile from source.

See [instructions in NetCDF95
feedstock](https://github.com/conda-forge/netcdf95-feedstock#installing-netcdf95).

## Compilation from source

### Dependencies

- [CMake](https://cmake.org/download) (version &ge; 3.21)[^1].

- The [NetCDF-C
  library](https://docs.unidata.ucar.edu/nug/current/getting_and_building_netcdf.html)
  (version &ge; 4.6).

- The [NetCDF-Fortran
  library](https://www.unidata.ucar.edu/downloads/netcdf/index.jsp)
  (version &ge; 4.5).

- The Fortran compiler that was used to compile your installed
  NetCDF-Fortran library.

Under Ubuntu &ge; 22.04 or Linux Mint &ge; 21, you can install all these
dependencies with the following command:

	sudo apt install libnetcdff-dev gfortran cmake

### Instructions

1.	Download
	[NetCDF95](https://github.com/lguez/NetCDF95/archive/refs/heads/master.zip).

2.	Unzip it:

		unzip NetCDF95-master.zip

3.	Decide in which directory you want to install NetCDF95 after
	compilation and type the command below with your choice of
	directory after `-DCMAKE_INSTALL_PREFIX=` (enter an absolute
	path). For example:

        cmake -B build -S NetCDF95-master -DCMAKE_INSTALL_PREFIX=~/.local

	The command above is the configuration command. It will create a
	directory named build.

4.	Compile:

		cmake --build build

5.	Install:

        cmake --install build

You do not need to keep the downloaded directory NetCDF95-master nor
the build directory after installation.

### Advanced instructions

Most users should not need these advanded instructions.

- You can choose any name and any location for the build directory at
  the configuration step. You have to refer to the build directory at
  the compilation and installation steps:

        cmake -B /wherever/any/name -S NetCDF95-master -DCMAKE_INSTALL_PREFIX=~/.local
		cmake --build /wherever/any/name
		cmake --install /wherever/any/name


- NetCDF95 assumes that the Fortran default character kind is the same
  as the C character kind (the official NetCDF-Fortran interface makes
  the same assumption). You can test this by setting the option
  `ENABLE_TESTS` at configuration:

		cmake -B build -S NetCDF95-master -DENABLE_TESTS:BOOL=ON
		cmake --build build
		ctest --test-dir build/Tests

  If the test `default_c_char` fails then the procedures
  `nf95_inq_grpname`, `nf95_inq_grpname_full`,
  `nf95_inq_grp_full_ncid` and `nf95_get_att_text` are not reliable.

- You do not have to install. You can just use the compiled library in
  the build directory. So you do not have to specify the option
  `-DCMAKE_INSTALL_PREFIX=` and you can just skip the installation
  step.

- You can compile with debugging options by adding the option
  `-DCMAKE_BUILD_TYPE=Debug` to the command cmake.

### Troubleshooting

- If your installation of NetCDF or NetCDF-Fortran is in a
  non-standard location, and CMake does not find it, then re-run cmake
  setting the variable `CMAKE_PREFIX_PATH` to the directory containing
  it. CMake will then search `${CMAKE_PREFIX_PATH}/lib`,
  `${CMAKE_PREFIX_PATH}/include`, etc. For example, if you want to use
  the parallel-enabled version of NetCDF-C on Ubuntu or Linux Mint:

		cmake -B build -DCMAKE_PREFIX_PATH:PATH=/usr/lib/x86_64-linux-gnu/netcdf/mpi

- If you have several Fortran compilers on your machine, it is
  possible that CMake does not choose the one you want. Note that when
  you run cmake, it prints a line telling which compiler it is going
  to use. For example :

		-- The Fortran compiler identification is GNU 11.3.0

	So if you want another compiler, remove everything in the build
	directory and run cmake again setting the variable FC to the
	compiler you want. For example:

		rm -r build # the build directory!
		FC=ifort cmake -B build -DCMAKE_INSTALL_PREFIX=~/.local

[^1]: On Mac OS, after downloading the application from the CMake web
    site, run it, then click on "How to Install For Command Line Use"
    in the Tools menu.
