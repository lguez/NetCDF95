  ! -*- mode: f90; -*-
  
  ! Body of specific procedures of generic interface "nf95_get_var",
  ! with scalar argument "values".
  
  call check_start_count(ncid, varid, start, min_dims = 0, size_values = 1, &
       ncerr = ncerr_not_opt)

  if (ncerr_not_opt == nf95_noerr) then
     ncerr_not_opt = nf90_get_var(ncid, varid, values, start)

     if (present(ncerr)) then
        ncerr = ncerr_not_opt
     else
        if (ncerr_not_opt /= nf95_noerr) then
           if (present(start)) write(error_unit, fmt = *) "start = ", start
           if (present(new_missing)) write(error_unit, fmt = *) &
                "new_missing = ", new_missing
           call nf95_abort(procedure_name, ncerr_not_opt, ncid, varid)
        end if
     end if

     if (ncerr_not_opt == NF95_NOERR .and. present(new_missing)) then
        call nf95_get_missing(ncid, varid, missing)
        if (values == missing) values = new_missing
     end if
  else if (present(ncerr)) then
     ncerr = ncerr_not_opt
  else
     call nf95_abort(procedure_name // "::check_start_count", &
          ncerr_not_opt, ncid, varid)
  end if
