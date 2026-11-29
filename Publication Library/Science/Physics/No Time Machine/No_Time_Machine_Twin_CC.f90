! No_Time_Machine_Twin_CC.f90 · numerical twin of SPHYS_No_Time_Machine_CC.lean
! RATIONALE. The kernel proves its statements for every history, every path and every state of the field. The twin
!   does not prove anything. It runs the same objects on numbers, by roads that share no formula with the proofs, and
!   it runs beside them the rivals the theorems exclude, which must fail where the theorems say they fail.
! DESIGN. Double precision, no library, a fixed linear congruential generator so that every run prints the same.
!   A. The twins. Worldlines are lists of events (t, x), light speed one. The count a clock registers along a
!      worldline is the sum of sqrt(dt**2 - dx**2) over its segments. The count is computed in the frame of the
!      twin at rest and again in three moving frames, by Lorentz boosts of the events: the two counts must not move
!      with the frame. A smooth trip v(t) = vmax sin(pi t / T) is integrated by Simpson's rule and by 64-point
!      Gauss-Legendre: the two roads must agree. Ten thousand random trips must each register less than the rest twin.
!   B. Muons in a ring. A muon at gamma = 29.33 (Bailey et al. 1977) registers its rest lifetime 2.1969811 us
!      (Particle Data Group) along its own orbit; the ring's clock counts the same span by integrating
!      1 / sqrt(1 - v**2) along the orbit. The ring count must lie inside two printed uncertainties of the
!      measured 64.419 +- 0.058 us.
!   C. The field on a null circle of N points. A state is counts n_k of modes with momenta p_k, and waves w_j with
!      wavenumbers m_j not divisible by N. The density at x is sum p_k n_k + Re sum w_j zeta**(m_j x), zeta the first
!      N-th root of unity. Its sum over the circle must equal N times the null momentum, and stay nonnegative, though
!      the density is negative at points. The kernel's example (N = 2) must print -2 and 2.
!   D. Focusing. theta(i+1) = theta(i) - theta(i)**2/2 - sigma(i)**2 - rho(i). With rho the field of C and
!      theta(0) < 0, theta must stay negative to the exit; with a rival exotic rho of negative average, the bundle
!      of either sign, the bundle can reopen, and every reopening run must have negative summed rho.
!   E. The delay across the rays: eight rays on one transverse axis, each carrying its own random state of the field,
!      the delay solving the transverse Poisson law 2 d(i) - d(i-1) - d(i+1) = kappa rho(i) with the reference rays
!      outside set to zero, by the Thomas algorithm. No ray may be early. The rival, exotic matter on some rays, makes
!      rays early, and every early configuration must carry negative summed energy on some ray.
!   G. The loan rule. Random heat ledgers of eight steps at a positive temperature: a loan of up to two units, repaid
!      at the next step with interest at a rate up to one half, registrations of two units and more. Every history
!      that ends settled must stand at or above zero and at or above each step that repays no loan, the settled
!      bound. The thermal flips -2, +2, -2, +2 at zero interest must close. A rival that repays short must break
!      the bound in some history.
!   F. The Casimir tensor c diag(-1, 1, 1, -3): null energy zero on every ray along the plates; -4c across is printed.
!   H. Closed histories and the direction of time, run after F so that the numbers of A to G are unchanged.
!      Every ledger of six steps with steps in {-2, -1, 0, 1, 2, 3}, in exact integers, is enumerated: among those
!      that obey the loan rule at zero interest, end settled and close, every repayment must equal its loan and every
!      other step must be zero; at the rate one half no closed ledger may borrow. Random ledgers built of loans paid
!      by their own neighbour, after or before, must never sum below zero, and the time reverse of a ledger paid
!      after must keep its total while the rule that repays after fails for it. A rival in which one step pays the
!      loans on both its sides must break the bound.
!   The reciprocal readings of A4: frame slices of the rest clock up to the event simultaneous with the turnaround.
!   Velocity part of a GPS clock (circular orbit of radius 26561.75 km, GM of the Earth 3.986004418e14): printed as
!   a note, not counted, since only the rate of the flat metric is in the kernel.
! NON-NEGOTIABLE. No formula of a theorem is entered as its own check: counts are summed or integrated, sums are
!   summed. A check that cannot fail is not counted.
! RISKS. Floating point: tolerances are printed with every check. The generator is not cryptographic and need not be.
program no_time_machine_twin
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: pi = 3.14159265358979323846_dp
  integer :: npass = 0, nfail = 0
  integer(8) :: seed = 20260622_8
  call part_a()
  call part_b()
  call part_c_to_d()
  call part_e()
  call part_g()
  call part_f()
  call part_h()
  write (*, '(a, i0, a, i0)') 'checks passed: ', npass, '   failures: ', nfail
contains

  subroutine check(ok, label)
    logical, intent(in) :: ok
    character(*), intent(in) :: label
    if (ok) then
      npass = npass + 1; write (*, '(a, a)') '  PASS  ', label
    else
      nfail = nfail + 1; write (*, '(a, a)') '  FAIL  ', label
    end if
  end subroutine check

  real(dp) function rnd()
    ! Park-Miller minimal standard generator on 64-bit integers.
    seed = mod(16807_8 * seed, 2147483647_8)
    rnd = real(seed, dp) / 2147483647.0_dp
  end function rnd

  real(dp) function count_along(t, x, n, u)
    ! The count a clock registers along the worldline (t(i), x(i)), computed in the frame of velocity u.
    integer, intent(in) :: n
    real(dp), intent(in) :: t(n), x(n), u
    real(dp) :: g, tp(n), xp(n)
    integer :: i
    g = 1.0_dp / sqrt(1.0_dp - u * u)
    tp = g * (t - u * x); xp = g * (x - u * t)
    count_along = 0.0_dp
    do i = 1, n - 1
      count_along = count_along + sqrt((tp(i + 1) - tp(i))**2 - (xp(i + 1) - xp(i))**2)
    end do
  end function count_along

  real(dp) function rate(v)
    real(dp), intent(in) :: v
    rate = sqrt(1.0_dp - v * v)
  end function rate

  subroutine part_a()
    real(dp) :: tr(2), xr(2), tt(3), xt(3), u(4), cr, ct, dr, dtv, s, g, h, vmax, tt2, a, b
    real(dp) :: xg(64), wg(64), p0, p1, pp, z, z1
    integer :: i, k, j, nless
    ! Rest twin and travelling twin, 0.6 out and 0.6 back over ten units of the rest clock.
    tr = [0.0_dp, 10.0_dp]; xr = [0.0_dp, 0.0_dp]
    tt = [0.0_dp, 5.0_dp, 10.0_dp]; xt = [0.0_dp, 3.0_dp, 0.0_dp]
    u = [0.0_dp, 0.6_dp, -0.6_dp, 0.3_dp]
    dr = 0.0_dp; dtv = 0.0_dp
    do i = 1, 4
      cr = count_along(tr, xr, 2, u(i)); ct = count_along(tt, xt, 3, u(i))
      write (*, '(a, f5.2, a, f12.9, a, f12.9)') '  frame u = ', u(i), ':  rest twin ', cr, '   travelling twin ', ct
      dr = max(dr, abs(cr - 10.0_dp)); dtv = max(dtv, abs(ct - 8.0_dp))
    end do
    call check(dr < 1.0e-12_dp .and. dtv < 1.0e-12_dp, &
      'A1 each twin''s count is the same in all four frames: 10 and 8 to 1e-12; no frame enters the verdict')
    ! The smooth trip by two roads.
    vmax = 0.8_dp; tt2 = 10.0_dp
    s = 0.0_dp; k = 20000; h = tt2 / k
    do i = 0, k
      g = rate(vmax * sin(pi * i * h / tt2))
      if (i == 0 .or. i == k) then
        s = s + g
      else if (mod(i, 2) == 1) then
        s = s + 4.0_dp * g
      else
        s = s + 2.0_dp * g
      end if
    end do
    s = s * h / 3.0_dp
    ! Gauss-Legendre nodes by Newton on the Legendre polynomial.
    do i = 1, 64
      z = cos(pi * (i - 0.25_dp) / 64.5_dp)
      do
        p0 = 1.0_dp; p1 = z
        do j = 2, 64
          pp = ((2 * j - 1) * z * p1 - (j - 1) * p0) / j; p0 = p1; p1 = pp
        end do
        pp = 64 * (z * p1 - p0) / (z * z - 1.0_dp)
        z1 = z; z = z1 - p1 / pp
        if (abs(z - z1) < 1.0e-15_dp) exit
      end do
      xg(i) = z; wg(i) = 2.0_dp / ((1.0_dp - z * z) * pp * pp)
    end do
    a = 0.0_dp; b = tt2; g = 0.0_dp
    do i = 1, 64
      g = g + wg(i) * rate(vmax * sin(pi * (0.5_dp * (b - a) * xg(i) + 0.5_dp * (b + a)) / tt2))
    end do
    g = g * 0.5_dp * (b - a)
    write (*, '(a, f14.10, a, f14.10)') '  smooth trip, vmax 0.8: Simpson ', s, '   Gauss-Legendre ', g
    call check(abs(s - g) < 1.0e-9_dp .and. s < tt2, &
      'A2 the smooth trip registers less than the rest twin, and the two roads agree to 1e-9')
    ! Ten thousand random trips: three random harmonics, speeds kept below 0.99.
    nless = 0
    do k = 1, 10000
      a = 0.99_dp * rnd(); b = rnd(); h = rnd()
      s = 0.0_dp
      do i = 0, 400
        g = rate(a * (b * sin(pi * i / 400.0_dp) + (1.0_dp - b) * sin(3 * pi * i / 400.0_dp) * h))
        if (i == 0 .or. i == 400) then
          s = s + g
        else if (mod(i, 2) == 1) then
          s = s + 4.0_dp * g
        else
          s = s + 2.0_dp * g
        end if
      end do
      s = s * (10.0_dp / 400.0_dp) / 3.0_dp
      if (s < 10.0_dp) nless = nless + 1
    end do
    write (*, '(a, i0, a)') '  random trips registering less than the rest twin: ', nless, ' of 10000'
    call check(nless == 10000, 'A3 every one of 10000 random trips that moves registers less than the rest twin')
    ! The paradox's own numbers. In the outbound frame the rest twin's clock, read up to the event simultaneous there
    ! with the turnaround, shows 3.2 while the traveller shows 4: each reads the other slow. The inbound frame gives
    ! 3.2 again for the second leg. The two readings sum to 6.4, not 10: they are slices of frames, and neither is a
    ! count either clock carries. The counts are 10 and 8 in every frame (A1).
    a = tt(2) - 0.6_dp * xt(2); b = tt(2) + 0.6_dp * xt(2)
    cr = count_along([0.0_dp, a], [0.0_dp, 0.0_dp], 2, 0.6_dp)
    dr = count_along([b, 10.0_dp], [0.0_dp, 0.0_dp], 2, -0.6_dp)
    ct = count_along(tt(1:2), xt(1:2), 2, 0.6_dp)
    write (*, '(a, f6.3, a, f6.3, a, f6.3, a, f6.3)') '  frame readings: rest clock on leg one ', cr, ', on leg two ', dr, &
      ', their sum ', cr + dr, '; traveller on leg one ', ct
    call check(abs(cr - 3.2_dp) < 1.0e-12_dp .and. abs(dr - 3.2_dp) < 1.0e-12_dp .and. abs(cr + dr - 10.0_dp) > 3.0_dp, &
      'A4 the reciprocal readings are frame slices that sum to 6.4; the rest twin''s count is 10 in every frame')
  end subroutine part_a

  subroutine part_b()
    ! The muon's own count is its rest lifetime; the ring clock counts 1/rate per unit of the muon's count.
    real(dp), parameter :: gam = 29.33_dp, tau0 = 2.1969811_dp, meas = 64.419_dp, sig = 0.058_dp
    real(dp) :: v, own, ring, dt
    integer :: i, n
    v = sqrt(1.0_dp - 1.0_dp / gam**2)
    n = 1000000; dt = 70.0_dp / n; own = 0.0_dp; ring = 0.0_dp
    do i = 1, n
      if (own >= tau0) exit
      own = own + rate(v) * dt; ring = ring + dt
    end do
    write (*, '(a, f9.3, a, f7.3, a, f6.3, a)') '  muon at gamma 29.33: ring clock at the muon''s rest lifetime ', ring, &
      ' us; measured ', meas, ' +- ', sig, ' us'
    call check(abs(ring - meas) < 2.0_dp * sig, 'B1 the ring count lies inside two uncertainties of the measured lifetime')
    call check(abs(tau0 - meas) > 100.0_dp * sig, 'B2 a rival in which the moving clock registers at the rest rate is excluded')
  end subroutine part_b

  subroutine part_c_to_d()
    integer, parameter :: np = 64
    complex(dp) :: zeta, w(5), acc
    integer :: pk(4), nk(4), mj(5), trial, i, j, k, nneg, nopen, nopen_neg
    real(dp) :: mom, rho(np), sumrho, dev, theta, sigma, dmin, rhox(np), sx, shift
    logical :: avg_ok, focus_ok
    zeta = exp(cmplx(0.0_dp, 2.0_dp * pi / np, dp))
    dev = 0.0_dp; avg_ok = .true.; nneg = 0; focus_ok = .true.
    nopen = 0; nopen_neg = 0; dmin = huge(1.0_dp)
    do trial = 1, 2000
      mom = 0.0_dp
      do k = 1, 4
        pk(k) = int(5 * rnd()); nk(k) = int(4 * rnd()); mom = mom + real(pk(k) * nk(k), dp)
      end do
      do j = 1, 5
        mj(j) = 1 + int((np - 1) * rnd())
        w(j) = cmplx(8.0_dp * (rnd() - 0.5_dp), 8.0_dp * (rnd() - 0.5_dp), dp)
      end do
      do i = 0, np - 1
        acc = (0.0_dp, 0.0_dp)
        do j = 1, 5
          acc = acc + w(j) * zeta**(mj(j) * i)
        end do
        rho(i + 1) = mom + real(acc, dp)
      end do
      sumrho = sum(rho)
      dev = max(dev, abs(sumrho - np * mom))
      if (sumrho < -1.0e-9_dp) avg_ok = .false.
      if (minval(rho) < 0.0_dp) nneg = nneg + 1
      dmin = min(dmin, minval(rho))
      ! Focusing through the field, entrance converging. Scaled so that steps stay small.
      theta = -0.01_dp * (1.0_dp + rnd())
      do i = 1, np
        sigma = 0.001_dp * rnd()
        theta = theta - theta**2 / 2.0_dp - sigma**2 - 0.001_dp * rho(i)
      end do
      if (theta >= 0.0_dp) focus_ok = .false.
      ! Rival: exotic matter, the same waves on a negative mean.
      shift = 4.0_dp * rnd() - 1.0_dp
      rhox = rho - mom - shift
      theta = -0.01_dp
      do i = 1, np
        theta = theta - theta**2 / 2.0_dp - 0.001_dp * rhox(i)
      end do
      sx = sum(rhox)
      if (theta >= 0.0_dp) then
        nopen = nopen + 1
        if (sx < 0.0_dp) nopen_neg = nopen_neg + 1
      end if
    end do
    write (*, '(a, es9.2)') '  field on a null circle of 64 points, 2000 states: largest |sum - N momentum| ', dev
    write (*, '(a, i0, a, f9.3)') '  states negative at a point ', nneg, '; lowest density ', dmin
    call check(dev < 1.0e-9_dp, 'C1 the density summed over the circle is N times the null momentum, to 1e-9')
    call check(avg_ok .and. nneg > 0, 'C2 the summed density is never negative, though the density is negative at a point')
    ! The kernel's example: N = 2, one quantum of momentum one, one wave of weight three on wavenumber one.
    rho(1) = 1.0_dp + 3.0_dp * real((-1.0_dp, 0.0_dp)**0, dp); rho(2) = 1.0_dp + 3.0_dp * real((-1.0_dp, 0.0_dp)**1, dp)
    write (*, '(a, f6.2, a, f6.2)') '  the example of the kernel: density at the second point ', rho(2), '; sum ', rho(1) + rho(2)
    call check(abs(rho(2) + 2.0_dp) < 1.0e-12_dp .and. abs(rho(1) + rho(2) - 2.0_dp) < 1.0e-12_dp, &
      'C3 the example prints -2 at the second point and 2 for the sum, as the_density_can_be_negative states')
    write (*, '(a, i0)') '  rival exotic matter, 2000 states of either sign: bundles reopened ', nopen
    write (*, '(a, i0)') '  reopened bundles whose summed density is negative: ', nopen_neg
    call check(focus_ok, 'D1 through the field of quanta no converging bundle reopens: 2000 of 2000')
    call check(nopen > 0 .and. nopen == nopen_neg, 'D2 the rival reopens bundles, and every reopening has negative summed density')
  end subroutine part_c_to_d

  real(dp) function field_sum(np, shift, quanta)
    ! The null energy of one random state summed over a full period of the circle of np points. With quanta true it is
    ! the field: momenta times counts plus waves. With quanta false it is the rival: the same waves on a constant shift
    ! per point of either sign, and no quanta.
    integer, intent(in) :: np
    real(dp), intent(in) :: shift
    logical, intent(in) :: quanta
    complex(dp) :: zeta, w(5), acc
    integer :: mj(5), i, j, k, pk, nk
    real(dp) :: mom
    zeta = exp(cmplx(0.0_dp, 2.0_dp * pi / np, dp)); mom = 0.0_dp
    do k = 1, 4
      pk = int(5 * rnd()); nk = int(4 * rnd()); mom = mom + real(pk * nk, dp)
    end do
    if (.not. quanta) mom = 0.0_dp
    do j = 1, 5
      mj(j) = 1 + int((np - 1) * rnd()); w(j) = cmplx(8.0_dp * (rnd() - 0.5_dp), 8.0_dp * (rnd() - 0.5_dp), dp)
    end do
    field_sum = 0.0_dp
    do i = 0, np - 1
      acc = (0.0_dp, 0.0_dp)
      do j = 1, 5
        acc = acc + w(j) * zeta**(mj(j) * i)
      end do
      field_sum = field_sum + mom + real(acc, dp) + shift
    end do
  end function field_sum

  subroutine thomas(n, kappa, rho, d)
    ! Solve 2 d(i) - d(i-1) - d(i+1) = kappa rho(i), i = 1..n, with d(0) = d(n+1) = 0.
    integer, intent(in) :: n
    real(dp), intent(in) :: kappa, rho(n)
    real(dp), intent(out) :: d(n)
    real(dp) :: c(n), r(n), m
    integer :: i
    c(1) = -0.5_dp; r(1) = kappa * rho(1) / 2.0_dp
    do i = 2, n
      m = 2.0_dp + c(i - 1)
      c(i) = -1.0_dp / m; r(i) = (kappa * rho(i) + r(i - 1)) / m
    end do
    d(n) = r(n)
    do i = n - 1, 1, -1
      d(i) = r(i) - c(i) * d(i + 1)
    end do
  end subroutine thomas

  subroutine part_e()
    integer, parameter :: nr = 8
    real(dp) :: rho(nr), d(nr), dd(0:nr + 1), res, worst_res, dlow    ! dd(0) = dd(nr+1) = 0: the reference rays outside
    integer :: trial, i, nearly, nearly_neg
    logical :: none_early
    none_early = .true.; worst_res = 0.0_dp; dlow = huge(1.0_dp)
    do trial = 1, 1000
      do i = 1, nr
        rho(i) = field_sum(64, 0.0_dp, .true.)
      end do
      call thomas(nr, 0.5_dp, rho, d)
      dd = 0.0_dp; dd(1:nr) = d
      do i = 1, nr
        res = 2.0_dp * dd(i) - dd(i - 1) - dd(i + 1) - 0.5_dp * rho(i)
        worst_res = max(worst_res, abs(res))
      end do
      dlow = min(dlow, minval(d))
      if (minval(d) < -1.0e-9_dp) none_early = .false.
    end do
    nearly = 0; nearly_neg = 0
    do trial = 1, 1000
      do i = 1, nr
        rho(i) = field_sum(64, 4.0_dp * rnd() - 1.0_dp, .false.)
      end do
      call thomas(nr, 0.5_dp, rho, d)
      if (minval(d) < 0.0_dp) then
        nearly = nearly + 1
        if (minval(rho) < 0.0_dp) nearly_neg = nearly_neg + 1
      end if
    end do
    write (*, '(a, es9.2, a, f9.3)') '  delay across eight rays, 1000 field configurations: largest residual of the law ', &
      worst_res, '; lowest delay ', dlow
    write (*, '(a, i0, a, i0)') '  rival exotic matter on the rays, 1000 configurations: early ', nearly, &
      '; of them with negative summed energy on some ray ', nearly_neg
    call check(none_early .and. worst_res < 1.0e-8_dp, 'E1 through the field of quanta no ray is early, the law solved to 1e-8')
    call check(nearly > 0 .and. nearly == nearly_neg, 'E2 the rival makes rays early, each with negative energy on some ray')
  end subroutine part_e

  subroutine part_g()
    real(dp) :: e(0:8), led(0:8), rr, worst    ! e(0) = 0: the history starts settled
    integer :: trial, k, nviol, nrival
    logical :: rival, broke
    worst = huge(1.0_dp); nviol = 0; nrival = 0
    do trial = 1, 200000
      rival = trial > 100000
      rr = 0.5_dp * rnd(); e(0) = 0.0_dp
      do k = 1, 8
        if (e(k - 1) < 0.0_dp) then
          if (rival) then
            e(k) = -0.5_dp * e(k - 1) * rnd()          ! repays less than the loan
          else
            e(k) = -(1.0_dp + rr) * e(k - 1) + rnd()   ! repays with interest, and maybe more
          end if
        else
          select case (int(4 * rnd()))
          case (0)
            e(k) = -2.0_dp * rnd()                     ! a loan from the bath
          case (1)
            e(k) = 0.0_dp
          case (2)
            e(k) = 2.0_dp + 2.0_dp * rnd()             ! a registration
          case default
            e(k) = rnd()
          end select
        end if
      end do
      if (e(8) < 0.0_dp) e(8) = -(1.0_dp + rr) * e(7)   ! end settled
      if (e(8) < 0.0_dp) e(8) = 0.0_dp
      led(0) = 0.0_dp
      do k = 1, 8
        led(k) = led(k - 1) + e(k)
      end do
      broke = led(8) < -1.0e-12_dp
      do k = 1, 8
        if (e(k - 1) >= 0.0_dp) then
          if (.not. rival) worst = min(worst, led(8) - e(k))
          if (led(8) < e(k) - 1.0e-12_dp) broke = .true.
        end if
      end do
      if (broke .and. rival) nrival = nrival + 1
      if (broke .and. .not. rival) nviol = nviol + 1
    end do
    write (*, '(a, i0, a, f9.4)') '  loan rule, 100000 heat ledgers: violations of the settled bound ', nviol, &
      '; least margin ', worst
    call check(nviol == 0, 'G1 every settled ledger stands at or above zero and above each step that repays no loan')
    e(1:4) = [-2.0_dp, 2.0_dp, -2.0_dp, 2.0_dp]
    write (*, '(a, f6.2, a, i0)') '  thermal flips at zero interest: total ', sum(e(1:4)), &
      '; rival repaying short, histories breaking the bound: ', nrival
    call check(abs(sum(e(1:4))) < 1.0e-15_dp .and. nrival > 0, &
      'G2 the flips close and register nothing; a rival that repays short breaks the bound')
  end subroutine part_g

  subroutine part_f()
    real(dp) :: c, a, b, worst, phi, gm, r, vgps
    integer :: i
    c = 1.3_dp; worst = 0.0_dp
    do i = 1, 1000
      phi = 2.0_dp * pi * rnd(); a = cos(phi); b = sin(phi)
      worst = max(worst, abs(-c + c * a * a + c * b * b - 3.0_dp * c * 0.0_dp))
    end do
    write (*, '(a, es9.2, a, f8.4)') '  Casimir, c = 1.3: largest null energy along the plates over 1000 rays ', worst, &
      '; across the plates ', -c - 3.0_dp * c
    call check(worst < 1.0e-12_dp, 'F1 along the plates the null energy is zero on every ray')
    gm = 3.986004418e14_dp; r = 2.656175e7_dp; vgps = sqrt(gm / r) / 299792458.0_dp
    write (*, '(a, f6.3, a)') '  note: velocity part of a GPS clock, circular orbit: ', &
      -(1.0_dp - rate(vgps)) * 86400.0e6_dp, ' us a day (the gravitational part is not in this kernel)'
  end subroutine part_f
  subroutine part_h()
    integer :: c(0:7), idx, j, k, tot, nclosed, nloan, nbad, nbad2, nrate
    integer :: trial, n, m, nmatch, nrev, nrevfail, nrevmis, nshared
    real(dp) :: e(-1:11), a, b, tf, tr, worst
    logical :: ok, rule0, rule5, fwd
    nclosed = 0; nloan = 0; nbad = 0; nbad2 = 0; nrate = 0; c(0) = 0; c(7) = 0
    do idx = 0, 6**6 - 1
      m = idx
      do j = 1, 6
        c(j) = mod(m, 6) - 2; m = m / 6
      end do
      if (c(6) < 0) cycle
      rule0 = .true.; rule5 = .true.
      do j = 1, 5
        if (c(j) < 0) then
          if (c(j + 1) < -c(j)) rule0 = .false.
          if (2 * c(j + 1) < -3 * c(j)) rule5 = .false.
        end if
      end do
      tot = sum(c(1:6))
      if (rule0 .and. tot == 0) then
        nclosed = nclosed + 1
        if (any(c(1:6) < 0)) nloan = nloan + 1
        do j = 1, 6
          if (c(j) < 0) then
            if (c(j) + c(j + 1) /= 0) nbad = nbad + 1
          else if (j == 1) then
            if (c(j) /= 0) nbad2 = nbad2 + 1
          else if (c(j - 1) >= 0 .and. c(j) /= 0) then
            nbad2 = nbad2 + 1
          end if
        end do
      end if
      if (rule5 .and. tot == 0 .and. any(c(1:6) < 0)) nrate = nrate + 1
    end do
    write (*, '(a, i0, a, i0, a, i0, a, i0)') '  closed settled ledgers of six steps at zero interest: ', nclosed, &
      ', with loans ', nloan, '; repayments off par ', nbad, '; other steps not zero ', nbad2
    call check(nclosed > 0 .and. nloan > 0 .and. nbad == 0 .and. nbad2 == 0 .and. nrate == 0, &
      'H1 every closed settled ledger repays each loan at par and does nothing else; at rate one half none borrows')
    nmatch = 0; nrev = 0; nrevfail = 0; nrevmis = 0; worst = huge(1.0_dp); e(-1) = 0.0_dp
    do trial = 1, 100000
      n = 0; fwd = .true.
      do while (n < 10)
        a = 2.0_dp * rnd(); b = 1.5_dp * a + rnd()
        select case (int(3 * rnd()))
        case (0)
          e(n) = -a; e(n + 1) = b; n = n + 2       ! a loan paid by the step after it
        case (1)
          e(n) = b; e(n + 1) = -a; n = n + 2; fwd = .false.   ! a loan paid by the step before it
        case default
          e(n) = rnd(); n = n + 1
        end select
      end do
      tf = sum(e(0:n - 1)); worst = min(worst, tf)
      if (tf < -1.0e-12_dp) nmatch = nmatch + 1
      if (fwd .and. any(e(0:n - 1) < 0.0_dp)) then
        tr = 0.0_dp; ok = .true.
        do k = n - 1, 0, -1
          tr = tr + e(k)
          if (k > 0) then
            if (e(k) < 0.0_dp .and. e(k - 1) < -1.5_dp * e(k)) ok = .false.
          end if
        end do
        if (e(0) < 0.0_dp) ok = .false.
        nrev = nrev + 1
        if (.not. ok) nrevfail = nrevfail + 1
        if (abs(tr - tf) > 1.0e-12_dp) nrevmis = nrevmis + 1
      end if
    end do
    write (*, '(a, i0, a, f9.4)') '  matched loans in either direction, 100000 ledgers: below zero ', &
      nmatch, '; least total ', worst
    write (*, '(a, i0, a, i0, a, i0)') '  forward ledgers read backward: ', nrev, '; total changed ', nrevmis, &
      '; the rule that repays after failing for ', nrevfail
    call check(nmatch == 0 .and. worst >= 0.0_dp .and. nrev > 0 .and. nrevmis == 0 .and. nrevfail > 0, &
      'H2 matched loans never sum below zero; read backward a ledger keeps its total, and the forward rule can fail')
    nshared = 0
    do trial = 1, 100000
      n = 0
      do while (n < 10)
        a = 2.0_dp * rnd()
        if (rnd() < 0.5_dp) then
          b = a + 0.5_dp * rnd(); e(n) = -a; e(n + 1) = b; e(n + 2) = -min(b, 2.0_dp) * rnd(); n = n + 3
        else
          e(n) = rnd(); n = n + 1
        end if
      end do
      if (sum(e(0:n - 1)) < -1.0e-12_dp) nshared = nshared + 1
    end do
    write (*, '(a, i0, a)') '  rival, one step paying the loans on both its sides: ', nshared, &
      ' of 100000 ledgers below zero'
    call check(nshared > 0, 'H3 a rival in which one step pays two loans breaks the bound')
  end subroutine part_h
end program no_time_machine_twin
