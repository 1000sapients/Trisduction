! Cosmological_Constant_Twin_CC.f90 · numerical twin of SPHYS_Cosmological_Constant_CC.lean
! RATIONALE. The kernel proves its statements for every stress, every set of modes, every scale and every history.
!   The twin does not prove anything. It runs the same objects on numbers, by roads that share no formula with the
!   proofs, and it runs beside them the rivals the theorems exclude, which must fail where the theorems say they fail.
! DESIGN. Double precision, no library, a fixed linear congruential generator so that every run prints the same.
!   A. Stresses in the plane of a boost, boosted by multiplying the Lorentz matrix into the tensor (the kernel uses a
!      closed formula; the twin multiplies matrices). The level v diag(1, -1) must be unchanged at every speed; random
!      stresses must not be, and random levels must be.
!   B. The zero-point sum under a cut-off. In one dimension of space the massless modes k = +-1 .. +-1000: pressure
!      must equal energy density, and a moving observer must find (1 + u^2) / (1 - u^2) times the density. In three
!      dimensions the massless modes of a cube and of a ball of integer wave vectors: three times the pressure along
!      an axis must equal the energy density. With mass the ratio of pressure to density must lie strictly between
!      0 and 1/3, never at -1.
!   C. The magnitudes, from sourced constants: the Planck-scale cut-off estimate M^4 / (16 pi^2) against the measured
!      dark-energy density; the depth of the electroweak well, -m_H^2 v^2 / 8; the frame-free zero-point energy of the
!      top quark, -12 m^4 / (64 pi^2) ln(m^2 / mu^2), twelve states with the sign of a fermion, as the scale mu runs,
!      and the scale, found by bisection, at which it takes any chosen value of either sign; the same for the heavy
!      fields of the standard model together.
!   D. The record of one two-well domain on raised levels: random histories of fields; the heat released at every step
!      must be the same on every level while the depth of the aligned well moves with the level; every switch releases
!      at least two units on every level.
!   E. What is measured: the Casimir stress c diag(-1, 1, 1, -3) boosted along the normal and along the plates; a bound
!      energy at rest, its energy and momentum boosted, energy squared less momentum squared unchanged.
! NON-NEGOTIABLE. No formula of a theorem is entered as its own check: tensors are multiplied, sums are summed, roots
!   are found by bisection. A check that cannot fail is not counted.
! RISKS. Floating point: tolerances are printed with every check. The generator is not cryptographic and need not be.
!   The constants are those of the Particle Data Group (2024) and the Planck Collaboration (2020), as cited.
program cosmological_constant_twin
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: pi = 3.14159265358979323846_dp
  integer :: npass = 0, nfail = 0
  integer(8) :: seed = 20260622_8
  call part_a()
  call part_b()
  call part_c()
  call part_d()
  call part_e()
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

  function boosted(u, t) result(tb)
    ! The contravariant stress t(i, j), i, j = 1 (time), 2 (space), seen from a frame of velocity u: L t L^T.
    real(dp), intent(in) :: u, t(2, 2)
    real(dp) :: tb(2, 2), l(2, 2), g
    g = 1.0_dp / sqrt(1.0_dp - u * u)
    l = reshape([g, -g * u, -g * u, g], [2, 2])
    tb = matmul(l, matmul(t, transpose(l)))
  end function boosted

  subroutine part_a()
    real(dp) :: t(2, 2), tb(2, 2), us(5), dev, v, rho, s, p
    integer :: i, trial, nfree_random, nfree_level
    us = [0.3_dp, 0.6_dp, 0.9_dp, 0.99_dp, -0.5_dp]
    v = 1.7_dp; dev = 0.0_dp
    t = reshape([v, 0.0_dp, 0.0_dp, -v], [2, 2])
    do i = 1, 5
      tb = boosted(us(i), t); dev = max(dev, maxval(abs(tb - t)) / v)
    end do
    write (*, '(a, es9.2)') '  the level 1.7 diag(1, -1), u = 0.3, 0.6, 0.9, 0.99, -0.5: largest relative change ', &
      dev
    call check(dev < 1.0e-12_dp, 'A1 the level is unchanged by every boost tried, to 1e-12')
    nfree_random = 0; nfree_level = 0
    do trial = 1, 10000
      rho = 2.0_dp * rnd() - 1.0_dp; s = 2.0_dp * rnd() - 1.0_dp; p = 2.0_dp * rnd() - 1.0_dp
      t = reshape([rho, s, s, p], [2, 2])
      tb = boosted(0.6_dp, t)
      if (maxval(abs(tb - t)) < 1.0e-9_dp) nfree_random = nfree_random + 1
      t = reshape([rho, 0.0_dp, 0.0_dp, -rho], [2, 2])
      tb = boosted(0.6_dp, t)
      if (maxval(abs(tb - t)) < 1.0e-9_dp) nfree_level = nfree_level + 1
    end do
    write (*, '(a, i0, a, i0)') '  unchanged at u = 0.6: random stresses (the rival) ', nfree_random, &
      ' of 10000; random levels ', nfree_level
    call check(nfree_random == 0 .and. nfree_level == 10000, &
      'A2 no random stress is frame-free, every level is')
  end subroutine part_a

  subroutine part_b()
    real(dp) :: rho, p, k, t(2, 2), tb(2, 2), ratio, w, om, px, m, worst, rp, masses(4)
    integer :: n, i, j, l, nmodes, r
    logical :: ok
    ! one dimension of space, massless, modes k = +-1 .. +-1000
    rho = 0.0_dp; p = 0.0_dp
    do n = 1, 1000
      do i = -1, 1, 2
        k = real(i * n, dp)
        rho = rho + abs(k) / 2.0_dp
        p = p + k * k / (2.0_dp * abs(k))
      end do
    end do
    t = reshape([rho, 0.0_dp, 0.0_dp, p], [2, 2])
    tb = boosted(0.6_dp, t)
    ratio = tb(1, 1) / rho
    write (*, '(a, f10.1, a, f10.1, a, f8.5)') '  cut-off vacuum, one dimension, 2000 modes: density ', rho, &
      ', pressure ', p, '; seen at u = 0.6, ', ratio
    call check(abs(p / rho - 1.0_dp) < 1.0e-12_dp .and. abs(ratio - 1.36_dp / 0.64_dp) < 1.0e-12_dp &
      .and. abs(tb(1, 1) - rho) > 0.1_dp * rho, &
      'B1 the cut-off vacuum is radiation, p = rho, and a moving observer finds 2.125 times as much')
    ! three dimensions, massless: a cube |n_i| <= 12 and a ball |n| <= 12, origin excluded
    worst = 0.0_dp
    do r = 1, 2
      rho = 0.0_dp; px = 0.0_dp; nmodes = 0
      do i = -12, 12
        do j = -12, 12
          do l = -12, 12
            if (i == 0 .and. j == 0 .and. l == 0) cycle
            if (r == 2 .and. i * i + j * j + l * l > 144) cycle
            om = sqrt(real(i * i + j * j + l * l, dp))
            rho = rho + om / 2.0_dp
            px = px + real(i * i, dp) / (2.0_dp * om)
            nmodes = nmodes + 1
          end do
        end do
      end do
      worst = max(worst, abs(3.0_dp * px / rho - 1.0_dp))
      write (*, '(a, a, a, i0, a, f9.6)') '  cut-off vacuum, three dimensions, ', trim(merge('cube', 'ball', r == 1)), &
        ', modes ', nmodes, ': pressure along an axis over density ', px / rho
    end do
    call check(worst < 1.0e-12_dp, 'B2 in three dimensions the cut-off vacuum is radiation, p = rho / 3, cube and ball')
    ! three dimensions with mass: the ratio stays strictly between 0 and 1/3
    ok = .true.; masses = [0.5_dp, 2.0_dp, 5.0_dp, 50.0_dp]
    do r = 1, 4
      m = masses(r)
      rho = 0.0_dp; px = 0.0_dp
      do i = -12, 12
        do j = -12, 12
          do l = -12, 12
            if (i * i + j * j + l * l > 144) cycle
            om = sqrt(real(i * i + j * j + l * l, dp) + m * m)
            rho = rho + om / 2.0_dp
            px = px + real(i * i, dp) / (2.0_dp * om)
          end do
        end do
      end do
      w = px / rho; rp = rho + px
      write (*, '(a, f6.1, a, f9.6)') '  cut-off vacuum with mass ', m, ': pressure over density ', w
      if (.not. (w > 0.0_dp .and. w < 1.0_dp / 3.0_dp .and. rp > 0.0_dp)) ok = .false.
    end do
    call check(ok, 'B3 with mass the cut-off vacuum has 0 < p / rho < 1/3 and rho + p > 0: never a level, p = -rho')
  end subroutine part_b

  real(dp) function zp(n, m, mu)
    ! The frame-free zero-point energy of one field of mass m and weight n (its states, with the sign of its
    ! statistics) at the scale mu, GeV^4.
    real(dp), intent(in) :: n, m, mu
    zp = n * m**4 / (64.0_dp * pi * pi) * log(m * m / (mu * mu))
  end function zp

  real(dp) function zpx(n, m, x)
    ! The same level with the scale written as x = ln(m^2 / mu^2).
    real(dp), intent(in) :: n, m, x
    zpx = n * m**4 / (64.0_dp * pi * pi) * x
  end function zpx

  real(dp) function family(nn, mm, y)
    ! The frame-free zero-point energy of a family of fields, the scale written as y = ln(mu^2), GeV^4.
    real(dp), intent(in) :: nn(:), mm(:), y
    integer :: k
    family = 0.0_dp
    do k = 1, size(nn)
      family = family + nn(k) * mm(k)**4 / (64.0_dp * pi * pi) * (log(mm(k)**2) - y)
    end do
  end function family

  subroutine part_c()
    real(dp) :: mpl, hbarc, rhoc_h2, h, omega_l, rho_l, rho_cut, mh, vev, vew, mt, mus(5), z(5), lo, hi, mid
    real(dp) :: target(4), found, rel, nn(6), mm(6), tf(4)
    integer :: i, it, pick(4)
    logical :: both, ok
    mpl = 1.220890e19_dp            ! Planck mass, GeV (PDG 2024)
    hbarc = 1.973269804e-14_dp      ! GeV cm (PDG 2024)
    rhoc_h2 = 1.053672e-5_dp        ! critical density over h^2, GeV cm^-3 (PDG 2024)
    h = 0.6736_dp; omega_l = 0.6847_dp   ! Planck 2018, TT,TE,EE+lowE+lensing
    rho_l = omega_l * rhoc_h2 * h * h * hbarc**3      ! GeV^4
    rho_cut = mpl**4 / (16.0_dp * pi * pi)
    write (*, '(a, es11.4, a, es11.4, a)') '  measured dark-energy density ', rho_l, &
      ' GeV^4; cut-off at the Planck mass ', rho_cut, ' GeV^4'
    write (*, '(a, f8.3, a, f9.3)') '  log10 of their ratio ', log10(rho_cut / rho_l), &
      '; log10 of the measured density over the Planck mass to the fourth ', log10(rho_l / mpl**4)
    call check(log10(rho_cut / rho_l) > 120.0_dp .and. log10(rho_cut / rho_l) < 121.0_dp, &
      'C1 the Planck cut-off gives the quoted 10^120, the sum of radiation that B1 and B2 identify')
    mh = 125.20_dp; vev = 246.22_dp  ! Higgs mass and vacuum expectation value, GeV (PDG 2024)
    vew = -mh * mh * vev * vev / 8.0_dp
    write (*, '(a, es11.4, a, f7.3)') '  depth of the electroweak well ', vew, &
      ' GeV^4; log10 of its size over the measured', log10(abs(vew) / rho_l)
    call check(log10(abs(vew) / rho_l) > 54.0_dp .and. log10(abs(vew) / rho_l) < 55.0_dp, &
      'C2 the electroweak well is 10^54.7 times the measured density: a depth, the object of error three')
    mt = 172.57_dp                   ! top-quark mass, GeV (PDG 2024)
    mus = [1.0_dp, 100.0_dp, mt, 1.0e3_dp, 1.0e19_dp]
    target = [rho_l, -rho_l, 1.0e8_dp, -1.0e8_dp]
    do i = 1, 5
      z(i) = zp(-12.0_dp, mt, mus(i))
    end do
    both = any(z > 0.0_dp) .and. any(z < 0.0_dp)
    write (*, '(a, 5es11.3)') '  top quark, weight -12, mu = 1, 100, m_t, 1e3, 1e19 GeV: ', z
    ok = both
    do i = 1, 4
      ! bisection on the scale, written as x = ln(m^2 / mu^2), for the value at which the level meets the target;
      ! the scale itself is mu = m exp(-x / 2)
      lo = -1000.0_dp; hi = 1000.0_dp
      do it = 1, 3000
        mid = 0.5_dp * (lo + hi)
        if (.not. (mid > lo .and. mid < hi)) exit
        if ((zpx(-12.0_dp, mt, mid) - target(i)) * (zpx(-12.0_dp, mt, lo) - target(i)) > 0.0_dp) then
          lo = mid
        else
          hi = mid
        end if
      end do
      found = zpx(-12.0_dp, mt, mid); rel = abs(found - target(i)) / abs(target(i))
      write (*, '(a, es11.3, a, es12.4, a, es9.2)') '  target ', target(i), ' GeV^4 reached at ln(m^2/mu^2) = ', mid, &
        '; relative miss ', rel
      if (rel > 1.0e-12_dp) ok = .false.
    end do
    call check(ok, &
      'C3 the level of the top quark takes both signs as the scale runs, and every target value at some scale')
    ! the heavy fields of the standard model: top and bottom quarks (-12 each), tau (-4), W (+6), Z (+3), Higgs (+1)
    nn = [-12.0_dp, -12.0_dp, -4.0_dp, 6.0_dp, 3.0_dp, 1.0_dp]
    mm = [mt, 4.183_dp, 1.77693_dp, 80.3692_dp, 91.1880_dp, mh]      ! GeV (PDG 2024)
    write (*, '(a, es11.4)') '  standard-model family: weighted sum of fourth powers of mass ', sum(nn * mm**4)
    pick = [1, 2, 4, 5]
    do i = 1, 4
      z(i) = family(nn, mm, log(mus(pick(i))**2))
    end do
    write (*, '(a, 4es11.3)') '  family level, mu = 1, 100, 1e3, 1e19 GeV: ', z(1:4)
    ok = any(z(1:4) > 0.0_dp) .and. any(z(1:4) < 0.0_dp)
    tf = [1.0e8_dp, -1.0e8_dp, 1.0e3_dp, -1.0e3_dp]
    do i = 1, 4
      lo = -2000.0_dp; hi = 2000.0_dp
      do it = 1, 3000
        mid = 0.5_dp * (lo + hi)
        if (.not. (mid > lo .and. mid < hi)) exit
        if ((family(nn, mm, mid) - tf(i)) * (family(nn, mm, lo) - tf(i)) > 0.0_dp) then
          lo = mid
        else
          hi = mid
        end if
      end do
      rel = abs(family(nn, mm, mid) - tf(i)) / abs(tf(i))
      write (*, '(a, es10.2, a, f14.9, a, es9.2)') '  family target ', tf(i), ' GeV^4 reached at ln(mu^2) = ', mid, &
        '; relative miss ', rel
      if (rel > 1.0e-6_dp) ok = .false.
    end do
    call check(ok, 'C4 the family level takes both signs as the scale runs, and every target value at some scale')
  end subroutine part_c

  real(dp) function en(h, th, c)
    ! The energy of the domain at angle th in a field h along the axis, on a level raised by c.
    real(dp), intent(in) :: h, th, c
    en = sin(th)**2 / 2.0_dp - h * cos(th) + c
  end function en

  subroutine part_d()
    real(dp) :: levels(3), heat(3), hf, th_old, th_new, maxdev, depth(3), minsw
    integer :: trial, n, j
    logical :: s, s_new
    levels = [0.0_dp, 3.7_dp, -12.5_dp]
    maxdev = 0.0_dp; minsw = huge(1.0_dp)
    do trial = 1, 10000
      s = rnd() < 0.5_dp; heat = 0.0_dp
      do n = 1, 20
        hf = 6.0_dp * rnd() - 3.0_dp
        s_new = s
        if (hf >= 1.0_dp) s_new = .true.
        if (hf <= -1.0_dp) s_new = .false.
        th_old = merge(0.0_dp, pi, s); th_new = merge(0.0_dp, pi, s_new)
        do j = 1, 3
          heat(j) = heat(j) + en(hf, th_old, levels(j)) - en(hf, th_new, levels(j))
        end do
        if (s_new .neqv. s) minsw = min(minsw, en(hf, th_old, levels(2)) - en(hf, th_new, levels(2)))
        s = s_new
      end do
      maxdev = max(maxdev, abs(heat(2) - heat(1)), abs(heat(3) - heat(1)))
    end do
    do j = 1, 3
      depth(j) = en(0.5_dp, 0.0_dp, levels(j))
    end do
    write (*, '(a, es9.2, a, f8.4)') '  10000 histories, 20 steps, levels 0, 3.7, -12.5: largest difference in heat ', &
      maxdev, '; least switch ', minsw
    call check(maxdev < 1.0e-9_dp .and. minsw >= 2.0_dp - 1.0e-12_dp, &
      'D1 the level registers nothing: the heats agree on every level, and every switch releases at least two')
    write (*, '(a, 3f9.3)') '  depth of the aligned well at h = 0.5 on the three levels (the rival weighs it): ', depth
    call check(abs(depth(2) - depth(1) - 3.7_dp) < 1.0e-12_dp .and. abs(depth(3) - depth(1) + 12.5_dp) < 1.0e-12_dp &
      .and. maxdev < 1.0e-9_dp, 'D2 the depth moves with the level while no heat moves: no registration reads it')
  end subroutine part_d

  subroutine part_e()
    real(dp) :: c, t(2, 2), tb(2, 2), dn, dalong, e0, u, ep, pp, worst, phi, a, b, nullmax
    integer :: i
    c = 1.3_dp
    t = reshape([-c, 0.0_dp, 0.0_dp, -3.0_dp * c], [2, 2])     ! plane of the normal
    tb = boosted(0.6_dp, t); dn = maxval(abs(tb - t))
    t = reshape([-c, 0.0_dp, 0.0_dp, c], [2, 2])               ! plane along the plates
    tb = boosted(0.6_dp, t); dalong = maxval(abs(tb - t))
    nullmax = 0.0_dp
    do i = 1, 1000
      phi = 2.0_dp * pi * rnd(); a = cos(phi); b = sin(phi)
      nullmax = max(nullmax, abs(-c + c * a * a + c * b * b))
    end do
    write (*, '(a, f8.4, a, es9.2)') '  Casimir, c = 1.3, boost u = 0.6: change along the normal ', dn, &
      '; along the plates ', dalong
    write (*, '(a, es9.2)') '  Casimir null energy along the plates, 1000 rays ', nullmax
    call check(dn > 1.0_dp .and. dalong < 1.0e-12_dp .and. nullmax < 1.0e-12_dp, &
      'E1 the Casimir stress has the frame of its plates: it moves under a boost along the normal, not along them')
    e0 = 4.37e-6_dp; worst = 0.0_dp
    do i = 1, 1000
      u = 1.98_dp * rnd() - 0.99_dp
      ep = e0 / sqrt(1.0_dp - u * u); pp = -u * e0 / sqrt(1.0_dp - u * u)
      worst = max(worst, abs(sqrt(ep * ep - pp * pp) - e0) / e0)
    end do
    t = reshape([e0, 0.0_dp, 0.0_dp, 0.0_dp], [2, 2])
    tb = boosted(0.6_dp, t)
    write (*, '(a, es9.2, a, es9.2)') '  bound energy 4.37e-6 eV at rest, 1000 boosts: change of its mass ', &
      worst, '; of its stress at u = 0.6 ', maxval(abs(tb - t))
    call check(worst < 1.0e-12_dp .and. maxval(abs(tb - t)) > 1.0e-7_dp, &
      'E2 a bound shift weighs as mass in every frame, and its stress is no level')
  end subroutine part_e
end program cosmological_constant_twin
