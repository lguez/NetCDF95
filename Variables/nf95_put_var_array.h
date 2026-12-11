  ! -*- mode: f90; -*-

  ! Body of specific procedures of generic interface "nf95_put_var",
  ! with array argument "values".

  call check_start_count(ncid, varid, start, count_nc, stride, rank_values, &
       size(values), ncerr_not_opt)

  if (ncerr_not_opt == nf95_noerr) then
     ncerr_not_opt = nf90_put_var(ncid, varid, values, start, count_nc, &
          stride, map)

     if (present(ncerr)) then
        ncerr = ncerr_not_opt
     else
        if (ncerr_not_opt /= nf95_noerr) call &
             nf95_abort(procedure_name, ncerr_not_opt, ncid, &
             varid)
     end if
  else if (present(ncerr)) then
     ncerr = ncerr_not_opt
  else
     call nf95_abort(procedure_name // "::check_start_count", &
          ncerr_not_opt, ncid, varid)
  end if
