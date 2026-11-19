module nf95_put_var_m

  use netcdf, only: nf90_put_var
  use nf95_abort_m, only: nf95_abort
  use check_start_count_m, only: check_start_count
  use nf95_constants, only: nf95_noerr

  implicit none

  interface nf95_put_var
     module procedure nf95_put_var_FourByteReal, nf95_put_var_FourByteInt, &
          nf95_put_var_EightByteReal, nf95_put_var_1D_FourByteReal, &
          nf95_put_var_1D_FourByteInt, nf95_put_var_1D_EightByteReal, &
          nf95_put_var_2D_FourByteReal, nf95_put_var_2D_FourByteInt, &
          nf95_put_var_2D_EightByteReal, nf95_put_var_3D_FourByteReal, &
          nf95_put_var_3D_EightByteReal, nf95_put_var_4D_FourByteReal, &
          nf95_put_var_4D_EightByteReal
  end interface nf95_put_var

  private
  public nf95_put_var

contains

  subroutine nf95_put_var_FourByteReal(ncid, varid, values, start, ncerr)

    use type_sizes, only: FourByteReal

    integer, intent(in) :: ncid, varid
    real(kind = FourByteReal), intent(in) :: values
    integer, dimension(:), optional, intent(in) :: start
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name = "nf95_put_var_FourByteReal"

    !-------------------

    include "nf95_put_var_scalar.h"

  end subroutine nf95_put_var_FourByteReal

  !***********************

  subroutine nf95_put_var_FourByteInt(ncid, varid, values, start, ncerr)

    use type_sizes, only: FourByteInt

    integer, intent(in) :: ncid, varid
    integer(kind = FourByteInt), intent(in) :: values
    integer, dimension(:), optional, intent(in) :: start
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name = "nf95_put_var_FourByteInt"

    !-------------------

    include "nf95_put_var_scalar.h"

  end subroutine nf95_put_var_FourByteInt

  !***********************

  subroutine nf95_put_var_EightByteReal(ncid, varid, values, start, ncerr)

    use type_sizes, only: EightByteReal

    integer, intent(in) :: ncid, varid
    real(kind = EightByteReal), intent(in) :: values
    integer, dimension(:), optional, intent(in) :: start
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name = "nf95_put_var_EightByteReal"

    !-------------------

    include "nf95_put_var_scalar.h"

  end subroutine nf95_put_var_EightByteReal

  !***********************

  subroutine nf95_put_var_1D_FourByteReal(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: FourByteReal

    integer,                         intent(in) :: ncid, varid
    real(kind = FourByteReal), intent(in) :: values(:)
    integer, dimension(:), optional, intent(in) :: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_1D_FourByteReal"
    integer, parameter:: rank_values = 1

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_1D_FourByteReal

  !***********************

  subroutine nf95_put_var_1D_FourByteInt(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: FourByteInt

    integer,                         intent(in) :: ncid, varid
    integer(kind = FourByteInt), intent(in) :: values(:)
    integer, dimension(:), optional, intent(in) :: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name = "nf95_put_var_1D_FourByteInt"
    integer, parameter:: rank_values = 1

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_1D_FourByteInt

  !***********************

  subroutine nf95_put_var_1D_EightByteReal(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: eightByteReal

    integer,                         intent(in) :: ncid, varid
    real (kind = EightByteReal),     intent(in) :: values(:)
    integer, dimension(:), optional, intent(in):: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_1D_EightByteReal"
    integer, parameter:: rank_values = 1

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_1D_EightByteReal

  !***********************

  subroutine nf95_put_var_2D_FourByteReal(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: FourByteReal

    integer,                         intent(in) :: ncid, varid
    real (kind = FourByteReal), intent(in) :: values(:, :)
    integer, dimension(:), optional, intent(in) :: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_2D_FourByteReal"
    integer, parameter:: rank_values = 2

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_2D_FourByteReal

  !***********************

  subroutine nf95_put_var_2D_FourByteint(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: FourByteInt

    integer,                         intent(in) :: ncid, varid
    integer(kind = FourByteInt), intent(in) :: values(:, :)
    integer, dimension(:), optional, intent(in) :: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_2D_FourByteint"
    integer, parameter:: rank_values = 2

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_2D_FourByteint

  !***********************

  subroutine nf95_put_var_2D_EightByteReal(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: EightByteReal

    integer,                         intent(in) :: ncid, varid
    real (kind = EightByteReal), intent(in) :: values(:, :)
    integer, dimension(:), optional, intent(in) :: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_2D_EightByteReal"
    integer, parameter:: rank_values = 2

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_2D_EightByteReal

  !***********************

  subroutine nf95_put_var_3D_FourByteReal(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: FourByteReal

    integer,                         intent(in) :: ncid, varid
    real (kind = FourByteReal), intent(in) :: values(:, :, :)
    integer, dimension(:), optional, intent(in) :: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_3D_FourByteReal"
    integer, parameter:: rank_values = 3

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_3D_FourByteReal

  !***********************

  subroutine nf95_put_var_3D_EightByteReal(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: eightByteReal

    integer,                         intent(in) :: ncid, varid
    real (kind = EightByteReal),     intent(in) :: values(:, :, :)
    integer, dimension(:), optional, intent(in) :: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_3D_EightByteReal"
    integer, parameter:: rank_values = 3

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_3D_EightByteReal

  !***********************

  subroutine nf95_put_var_4D_FourByteReal(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: FourByteReal

    integer,                         intent(in) :: ncid, varid
    real (kind = FourByteReal), intent(in) :: values(:, :, :, :)
    integer, dimension(:), optional, intent(in) :: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_4D_FourByteReal"
    integer, parameter:: rank_values = 4

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_4D_FourByteReal

  !***********************

  subroutine nf95_put_var_4D_EightByteReal(ncid, varid, values, start, &
       count_nc, stride, map, ncerr)

    use type_sizes, only: EightByteReal

    integer, intent(in):: ncid, varid
    real(kind = EightByteReal), intent(in):: values(:, :, :, :)
    integer, dimension(:), optional, intent(in):: start, count_nc, stride, map
    integer, intent(out), optional:: ncerr

    ! Local:
    integer ncerr_not_opt
    character(len=*), parameter:: procedure_name &
         = "nf95_put_var_4D_EightByteReal"
    integer, parameter:: rank_values = 4

    !-------------------

    include "nf95_put_var_array.h"

  end subroutine nf95_put_var_4D_EightByteReal

end module nf95_put_var_m
