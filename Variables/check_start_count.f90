module check_start_count_m

  implicit none

  private check_one_arg

contains

  subroutine check_start_count(ncid, varid, start, count_nc, stride, min_dims, &
       size_values, ncerr)

    ! This procedure checks that:

    ! - the size of start, count_nc and stride equals the number of
    ! dimensions of the NetCDF variable;

    ! - if count_nc is absent, the number of dimensions of the NetCDF
    ! variable is greater than or equal to min_dims;

    ! - if count_nc is present, size_values equals product(count_nc).

    use nf95_inquire_variable_m, only: nf95_inquire_variable
    use nf95_constants, only: nf95_noerr

    integer, intent(in):: ncid, varid
    integer, optional, intent(in):: start(:), count_nc(:), stride(:)

    integer, intent(in):: min_dims
    ! required minimum number of dimensions for the NetCDF variable

    integer, intent(in):: size_values ! size of dummy argument `values`
    integer, intent(out):: ncerr

    ! Variables local to the procedure:
    integer ndims

    !-------------------

    call nf95_inquire_variable(ncid, varid, ndims=ndims, ncerr = ncerr)

    if (ncerr == nf95_noerr) then
       ncerr = check_one_arg(ndims, start)

       if (ncerr == nf95_noerr) then
          ncerr = check_one_arg(ndims, count_nc)

          if (ncerr == nf95_noerr) then
             ncerr = check_one_arg(ndims, stride)

             if (ncerr == nf95_noerr) then
                if (present(count_nc)) then
                   if (size_values /= product(count_nc)) ncerr = -4
                else
                   if (min_dims > ndims) ncerr = - 2
                end if
             end if
          end if
       end if
    end if

  end subroutine check_start_count

  !**************************************************************

  integer function check_one_arg(ndims, checked_arg) result (ncerr)

    use nf95_constants, only: nf95_noerr

    integer, intent(in):: ndims
    integer, optional, intent(in):: checked_arg(:) ! start or count_nc

    !-------------------

    if (present(checked_arg)) then
       if (size(checked_arg) == ndims) then
          ncerr = nf95_noerr
       else
          ncerr = - 3
       end if
    else
       ncerr = nf95_noerr
    end if

  end function check_one_arg

end module check_start_count_m
