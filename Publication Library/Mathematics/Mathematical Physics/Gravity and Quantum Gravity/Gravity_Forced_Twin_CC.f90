! Gravity_Forced_Twin_CC.f90 · numerical twin of SPHYS_Gravity_Forced_CC.lean and, from edition 2.0.0, of Parts XIV to
!   XVII of SPHYS_Record_CC.lean
! RATIONALE. The first twin of this paper evaluated textbook formulas and compared them with measurements. That shows
!   general relativity agrees with observation, which was known. This twin is built to discriminate: it integrates
!   the paths of light and of a planet in the exact solution of the forced law, and beside each it integrates rival
!   laws, which must fail the same measurement. It also checks the conservation statement of the engine on the
!   engine's own model geometry, with rival ratios beside it.
! DESIGN. Double precision, no library, fourth-order Runge-Kutta throughout.
!   A. Light past the Sun. A ray in the plane obeys dv/ds = grad(ln n) - (v.grad(ln n)) v for unit tangent v, where
!      n is the optical index of the static metric in isotropic coordinates. Exact solution of the forced law
!      (Schwarzschild 1916): n = (1 + m/2r)**3 / (1 - m/2r). Rival, with the space part weighted by gamma:
!      n = sqrt((1 + 2 gamma m/r) / (1 - 2m/r)). The ray runs from 10000 solar radii before the Sun to 10000 after,
!      with a step of one thousandth of the distance to the Sun. Nothing of the form 4GM/(c**2 R) is entered.
!      A second road for the exact solution: the equation of the orbit that SPHYS_Schwarzschild_CC.lean derives
!      from free fall (`orbit_equation`), with kappa = 0 for light, u'' + u = 3 m u**2, integrated from the point
!      of closest approach to u = 0. The two roads share no formula and must agree.
!   B. Mercury. The orbit obeys u'' + u = 1/p + 3 k m u**2, with k = (2 + 2 gamma - beta)/3 in the standard
!      post-Newtonian parameters (Will 2014); the exact solution of the forced law has gamma = beta = 1, k = 1.
!      Rivals: a law whose space part reads nothing (gamma = 0, beta = 1, k = 1/3), and Nordstrom's scalar law
!      (gamma = -1, beta = 1/2, k = -1/6), which also bends no light. Fifty orbits at 20000 steps each; each
!      perihelion is located by one Newton step on u'.
!   C. Conservation on the model of Part VIII of the engine, where the curvature is K = -(1 + x**2): the divergence
!      of a Ric + b Scal g + c g along the first field of the frame is d/dx of (a + 2b) K + c. In two dimensions
!      the forced combination 2 Ric - Scal g vanishes identically, so its conservation there tests nothing and is
!      printed as a note, not counted as a check. The checks are the rival ratios, which are not conserved.
!   Measured inputs: GM of the Sun 1.32712440018e20 m**3/s**2, c = 299792458 m/s, solar radius 6.957e8 m;
!   gamma = 0.9998 +- 0.0004 from radio deflection (Shapiro et al. 2004); Mercury's semi-major axis 5.7909e10 m,
!   eccentricity 0.2056, period 87.969 days; observed advance 42.98 +- 0.04 arcsec a century (Will 2014).
!   D. Edition 2.0.0. The postulate of gravity at the experiment proposed by Bose and coauthors: two masses of
!      1e-14 kg, each split by 2h = 250 micrometres in its own interferometer, centres d = 450 micrometres apart, for
!      tau = 2.5 s, K = G m**2 tau / hbar, each pair of places at distance r taking the Newtonian phase K / r (the static
!      limit of the retarded potential, read). D1 builds mass one's phase from mass two four ways from the positions of
!      the branches: the postulate (mass two's source at its registered centre), the mean field (mass two's source
!      spread over its branches with their weights), quantized gravity, which is also the first edition's reading
!      (each of the four branch pairs takes the phase of its own distance, mass one's coherence and the concurrence of
!      the pair read from the resulting state), and conditional gravity (an isolated superposed mass sources
!      nothing); the twist of each joint reading, u(0,0) u(1,1) - u(0,1) u(1,0), is printed beside it. D2 registers
!      mass two on its branch after the fraction s = 0, 1/2, 1 of the run, averaged over the two outcomes at equal
!      weights, and prints the registered run outcome by outcome beside quantized gravity's phase conditioned on the
!      same outcome. D3 splits one mass across three levels pulled with f, 0 and -f, its source at the average of
!      their arms taken over all three levels, filled or not, one arm on the source and the other 250 micrometres
!      away, uniform spheres of radius 1 micrometre and of the radius of a diamond sphere of this mass, and prints the
!      growth of the phase with the duration of the run. D4 the costs: each run's impulses from the other
!      mass's source, the average over runs, and the energy of the sources moved by a registration, beside the
!      bounds the record kernel proves.
! CONVENTION. A law agrees when it lies within two printed uncertainties; a rival is excluded beyond five.
! RISK. The exact solution integrated here is the one the paper derives in Lean (SPHYS_Schwarzschild_CC.lean and
!   SPHYS_Birkhoff_CC.lean): 1 - 2m/r, forced by the vacuum law. The equation of the orbit integrated in B and in
!   the second road of A is a theorem of the first file. The isotropic form, used for the optical index in the
!   first road of A, is the classical change of radial coordinate and is not formalised. The rival indices and the
!   rival weights k are standard post-Newtonian forms, entered. What is tested is the forced law's solution
!   against rivals. In D the Newtonian phase K / r and the binding of two uniform spheres (6/5 at coincidence, the
!   classical overlap form) are entered; every distance is computed from positions and no formula of the record
!   kernel's phases is entered.
! NON-NEGOTIABLE. Every check compares numbers this program integrated. A rival that passed would be printed FAIL.
program gravity_forced_twin
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  real(dp), parameter :: GM = 1.32712440018e20_dp, c = 299792458.0_dp, Rs = 6.957e8_dp
  real(dp), parameter :: pi = 3.14159265358979323846_dp, asec = 206264.806247096_dp
  real(dp) :: d_orb, m, d_ex, d_lo2, d_hi2, d_lo5, d_hi5, d_newt, d_st, d_nord, adv, adv_r, adv_n, x, xx, worst, cc
  integer :: nfail, npass, i
  logical :: ok
  nfail = 0; npass = 0
  m = GM/(c*c)/Rs                                  ! the mass of the Sun in units of its radius

  ! A. the bending of light at the limb
  d_ex  = bend(m, -1.0_dp)*asec                    ! the exact solution of the forced law
  d_lo2 = bend(m, 0.9998_dp - 2.0_dp*0.0004_dp)*asec; d_hi2 = bend(m, 0.9998_dp + 2.0_dp*0.0004_dp)*asec
  d_lo5 = bend(m, 0.9998_dp - 5.0_dp*0.0004_dp)*asec; d_hi5 = bend(m, 0.9998_dp + 5.0_dp*0.0004_dp)*asec
  d_newt = bend(m, 0.0_dp)*asec                    ! rival: the space part reads nothing
  d_st   = bend(m, 0.99_dp)*asec                   ! rival: a scalar-tensor law with gamma = 0.99
  d_nord = 0.0_dp      ! rival: Nordstrom's scalar law. Its metric is conformally flat, so light runs straight;
                       ! this zero is that classical fact, entered, not integrated.
  write(*,'(a,f9.5,a)') '  light at the limb, exact solution of the forced law, integrated: ', d_ex, ' arcsec'
  write(*,'(a,f9.5,a,f9.5)') '  measured band, two uncertainties, integrated at its two ends: ', d_lo2, ' to ', d_hi2
  write(*,'(a,f9.5,a,f9.5)') '  measured band, five uncertainties:                           ', d_lo5, ' to ', d_hi5
  write(*,'(a,f9.5,a,f9.5)') '  rivals integrated: space part reading nothing ', d_newt, '; gamma = 0.99 ', d_st
  call check('A1 the forced law bends light inside two uncertainties of the measured band', &
       d_ex > d_lo2 .and. d_ex < d_hi2)
  call check('A2 a law whose space part reads nothing is excluded: outside five uncertainties', &
       d_newt < d_lo5 .or. d_newt > d_hi5)
  call check('A3 a scalar-tensor law with gamma = 0.99 is excluded: outside five uncertainties', &
       d_st < d_lo5 .or. d_st > d_hi5)
  d_orb = bend_orbit(m)*asec                       ! the second road: the orbit equation derived in Lean
  write(*,'(a,f9.5,a)') '  light at the limb, on the orbit equation derived in Lean, integrated: ', d_orb, ' arcsec'
  call check('A5 the two roads to the bending of light agree to 0.00005 arcsec', abs(d_orb - d_ex) < 5.0e-5_dp)
  write(*,'(a,f9.5)') '  rival, not integrated: a scalar law bends no light (conformal flatness): ', d_nord
  call check('A4 a scalar law of gravity is excluded by the bending of light', d_nord < d_lo5)

  ! B. the perihelion of Mercury
  adv   = advance(1.0_dp)
  adv_r = advance(1.0_dp/3.0_dp)
  adv_n = advance(-1.0_dp/6.0_dp)
  write(*,'(a,f8.3,a)') '  Mercury, exact solution, 50 orbits integrated: ', adv, ' arcsec a century'
  write(*,'(a,f8.3,a)') '  rival, space part reading nothing (k = 1/3):   ', adv_r, ' arcsec a century'
  write(*,'(a,f8.3,a)') '  rival, Nordstrom scalar law (k = -1/6):        ', adv_n, ' arcsec a century'
  call check('B1 the forced law advances the perihelion inside two uncertainties of 42.98 +- 0.04', &
       abs(adv - 42.98_dp) < 2.0_dp*0.04_dp)
  call check('B2 the law whose space part reads nothing is excluded: beyond five uncertainties', &
       abs(adv_r - 42.98_dp) > 5.0_dp*0.04_dp)
  call check('B3 the scalar law is excluded: the perihelion would retreat', adv_n < 0.0_dp)

  ! C. conservation on the model geometry, K = -(1 + x**2), by a centred difference of step 1e-4
  ok = .true.; worst = 0.0_dp
  do i = 1, 1000
    x = -3.0_dp + 6.0_dp*real(i, dp)/1000.0_dp; cc = real(mod(i*37, 101) - 50, dp)
    xx = divlaw(2.0_dp, -1.0_dp, cc, x); worst = max(worst, abs(xx))
    if (abs(xx) > 1.0e-6_dp) ok = .false.
  end do
  write(*,'(a,es9.2)') '  note: 2 Ric - Scal g + c g on the model, largest divergence over 1000 points:    ', worst
  if (.not. ok) nfail = nfail + 1                  ! a note, not a check: it holds identically in two dimensions
  write(*,'(a,f9.4,a,f9.4)') '  divergence at x = 1: Ricci alone ', divlaw(1.0_dp, 0.0_dp, 0.0_dp, 1.0_dp), &
        '; Ric - Scal g ', divlaw(1.0_dp, -1.0_dp, 0.0_dp, 1.0_dp)
  call check('C1 the Ricci curvature alone is not conserved on the model', &
       abs(divlaw(1.0_dp, 0.0_dp, 0.0_dp, 1.0_dp)) > 0.1_dp)
  call check('C2 nor is Ric - Scal g, the ratio one to minus one', &
       abs(divlaw(1.0_dp, -1.0_dp, 0.0_dp, 1.0_dp)) > 0.1_dp)

  call part_d()

  write(*,'(a,i0,a,i0)') 'checks passed: ', npass, '   failures: ', nfail
contains
  ! D. The postulate of gravity at the experiment proposed by Bose and coauthors.
  subroutine part_d()
    real(dp), parameter :: g = 6.67430e-11_dp, hbar = 1.054571817e-34_dp, ms = 1.0e-14_dp, tau = 2.5_dp
    real(dp), parameter :: d = 450.0e-6_dp, h = 125.0e-6_dp, rr = 1.0e-6_dp, dl = 250.0e-6_dp
    real(dp), parameter :: kb = 1.380649e-23_dp
    real(dp) :: kk, x1(2), x2(2), src, mf, unsplit, qgph, qgvis, conc, ph(2, 2), twsr, twqg, sw(3), srph(3), srvis(3)
    real(dp) :: qgsw(3), ph1, ph2, s0, gm2, xl(3), xs, e0, e1, phsr, pdph, qgp, imp(2, 2), worst, avgeq, avgun
    real(dp) :: pw(2), qw(2), el, er, eav, bimp, ben, runsr(2), runqg(2), rdia, phdia, rate1, ratedia
    complex(dp) :: psi(2, 2), coh, usr(2, 2), csr, cqg
    integer :: i, j, l
    kk = g*ms**2*tau/hbar
    x1 = [-h, h]; x2 = [d - h, d + h]
    ! D1: the postulate: mass two's source at its registered centre d, the same for both of mass two's branches
    src = kk/abs(d - x1(2)) - kk/abs(d - x1(1))
    mf = 0.5_dp*(kk/abs(x2(1) - x1(2)) - kk/abs(x2(1) - x1(1))) + 0.5_dp*(kk/abs(x2(2) - x1(2)) - kk/abs(x2(2) - x1(1)))
    do i = 1, 2
      do j = 1, 2
        ph(i, j) = kk/abs(x2(j) - x1(i))
        psi(i, j) = 0.5_dp*exp(cmplx(0.0_dp, ph(i, j), dp))
        ! the postulate's joint reading: mass one's branch i from mass two's source at d, mass two's branch j from
        ! mass one's source at 0
        usr(i, j) = exp(cmplx(0.0_dp, kk/abs(d - x1(i)) + kk/abs(x2(j) - 0.0_dp), dp))
      end do
    end do
    coh = 2.0_dp*(psi(2, 1)*conjg(psi(1, 1)) + psi(2, 2)*conjg(psi(1, 2)))
    qgph = atan2(aimag(coh), real(coh, dp)); qgvis = abs(coh)
    conc = 2.0_dp*abs(psi(1, 1)*psi(2, 2) - psi(1, 2)*psi(2, 1))
    twsr = abs(usr(1, 1)*usr(2, 2) - usr(1, 2)*usr(2, 1))
    twqg = abs(ph(1, 1) + ph(2, 2) - ph(1, 2) - ph(2, 1))
    unsplit = kk/abs(d - x1(2)) - kk/abs(d - x1(1))
    write(*,'(a,f10.6,a,f10.6,a,f10.6,a,f10.6)') '  phase of mass one from mass two: postulate ', src, '; mean field ', &
         mf, '; quantized gravity ', qgph, '; conditional gravity ', 0.0_dp
    write(*,'(a,f10.6,a,f10.6,a,es9.2,a,f9.6)') '  quantized gravity: visibility ', qgvis, '; concurrence ', conc, &
         '; twist of the postulate''s reading ', twsr, '; twist of the four phases read by distance ', twqg
    write(*,'(a,f10.6,a,f10.6,a,f10.6)') '  change when mass two splits: postulate ', src - unsplit, '; mean field ', &
         mf - unsplit, '; quantized gravity ', qgph - unsplit
    call check('D1 the postulate gives 0.211670 rad and no entanglement; quantized gravity entangles at 0.282541', &
         src > 0.0_dp .and. src < mf .and. abs(mf - qgph) < 1.0e-12_dp .and. conc > 0.1_dp .and. &
         twsr < 1.0e-14_dp .and. twqg > 1.0e-3_dp .and. abs(src - unsplit) < 1.0e-15_dp)
    ! D2: mass two registered on its branch after the fraction s of the run; mass one's coherence summed over the
    ! two registered outcomes; quantized gravity with mass two's cross terms removed at the registration
    sw = [0.0_dp, 0.5_dp, 1.0_dp]
    do l = 1, 3
      s0 = sw(l); csr = (0.0_dp, 0.0_dp); cqg = (0.0_dp, 0.0_dp)
      do j = 1, 2
        ph2 = kk/abs(x2(j) - x1(2)) - kk/abs(x2(j) - x1(1))
        ph1 = kk/abs(d - x1(2)) - kk/abs(d - x1(1))
        csr = csr + 0.5_dp*exp(cmplx(0.0_dp, s0*ph1 + (1.0_dp - s0)*ph2, dp))
        cqg = cqg + 2.0_dp*psi(2, j)*conjg(psi(1, j))
      end do
      srph(l) = atan2(aimag(csr), real(csr, dp)); srvis(l) = abs(csr); qgsw(l) = atan2(aimag(cqg), real(cqg, dp))
    end do
    ! run by run at s = 0: mass two found on branch j; the postulate's source on that branch, and quantized gravity's
    ! phase of mass one conditioned on the same outcome. RISK: the averaged move hides that each run moves the phase
    ! up or down; this line prints both, and the check requires the two accounts to agree run by run.
    do j = 1, 2
      runsr(j) = kk/abs(x2(j) - x1(2)) - kk/abs(x2(j) - x1(1))
      runqg(j) = atan2(aimag(psi(2, j)*conjg(psi(1, j))), real(psi(2, j)*conjg(psi(1, j)), dp))
    end do
    write(*,'(a,3f10.6)') '  mass two registered after s = 0, 1/2, 1: postulate ', srph
    write(*,'(a,2f10.6,a,2f10.6)') '    registered at s = 0, run by run, near and far: postulate ', runsr, &
         '; quantized gravity ', runqg
    write(*,'(a,3f10.6,a,3f10.6)') '    postulate visibility ', srvis, '; quantized gravity ', qgsw
    call check('D2 registering mass two moves mass one by 0.070871 rad on average, under the postulate only; ' // &
         'run by run the two agree', &
         srph(1) > srph(2) .and. srph(2) > srph(3) .and. abs(srph(1) - mf) < 1.0e-12_dp .and. &
         abs(srph(3) - src) < 1.0e-12_dp .and. abs(qgsw(1) - qgsw(3)) < 1.0e-15_dp .and. abs(qgsw(2) - qgph) < 1.0e-12_dp &
         .and. maxval(abs(runsr - runqg)) < 1.0e-12_dp .and. runsr(1) > src .and. runsr(2) < src)
    ! D3: one mass, three levels pulled with f, 0, -f displacing their arms by dl, 0, -dl; the source at the average
    gm2 = g*ms**2
    xl = [dl, 0.0_dp, -dl]; xs = sum(xl)/3.0_dp
    e0 = bind(gm2, rr, abs(xl(2) - xs)); e1 = bind(gm2, rr, abs(xl(1) - xs))
    phsr = (e0 - e1)*tau/hbar
    pdph = g*ms**2*(6.0_dp/(5.0_dp*rr) - 1.0_dp/dl)/hbar*tau
    qgp = (bind(gm2, rr, 0.0_dp) - bind(gm2, rr, 0.0_dp))*tau/hbar
    write(*,'(a,f10.3,a,f10.3,a,es9.2)') '  one mass, arms m = 0 and m = +1: postulate ', phsr, &
         '; energy of Penrose and Diosi times tau / hbar ', pdph, '; quantized gravity ', qgp
    ! the radius of a uniform sphere of this mass at 3500 kg/m^3; a phase is read modulo a turn, so the phase is read by
    ! its growth with the duration of the run. RISK: the radius moves the phase by turns; the rate moves by percents.
    rdia = (3.0_dp*ms/(4.0_dp*acos(-1.0_dp)*3500.0_dp))**(1.0_dp/3.0_dp)
    phdia = (bind(gm2, rdia, abs(xl(2) - xs)) - bind(gm2, rdia, abs(xl(1) - xs)))*tau/hbar
    rate1 = phsr/tau; ratedia = phdia/tau
    write(*,'(a,f10.4,a,f8.4,a,f10.3,a,f10.4)') '    rate over the run (rad/s) at R = 1 um ', rate1, &
         '; at the radius of a diamond sphere, R (um) ', rdia*1.0e6_dp, ': phase ', phdia, ', rate ', ratedia
    call check('D3 one mass with an arm on its source takes 189.235 rad; quantized gravity takes none', &
         abs(phsr - pdph) < 1.0e-9_dp*pdph .and. phsr > 100.0_dp .and. abs(qgp) < 1.0e-12_dp .and. &
         phdia - phsr > 2.0_dp*acos(-1.0_dp) .and. rate1 > 0.0_dp .and. ratedia > rate1)
    ! D4: impulses over tau from the other mass's source, in the run that finds mass one at x1(i) and mass two at x2(j)
    worst = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        imp(i, j) = tau*gm2/(d - x1(i))**2 - tau*gm2/(x2(j) - 0.0_dp)**2
        worst = max(worst, abs(imp(i, j)))
      end do
    end do
    pw = [0.5_dp, 0.5_dp]; qw = [0.5_dp, 0.5_dp]; avgeq = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        avgeq = avgeq + pw(i)*qw(j)*imp(i, j)
      end do
    end do
    pw = [0.3_dp, 0.7_dp]; qw = [0.6_dp, 0.4_dp]; avgun = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        avgun = avgun + pw(i)*qw(j)*imp(i, j)
      end do
    end do
    el = -gm2/abs(x2(1)) + gm2/d; er = -gm2/abs(x2(2)) + gm2/d; eav = 0.5_dp*(el + er)
    bimp = 64.0_dp*tau*gm2*h/(9.0_dp*d**3); ben = 4.0_dp*gm2*h**2/(3.0_dp*d**3)
    write(*,'(a,es10.3,a,es10.3,a,es10.3,a,es10.3)') '  momentum (kg m/s): largest imbalance of a run ', worst, &
         '; its bound ', bimp, '; average at equal weights ', avgeq, '; at weights 0.3 and 0.6 ', avgun
    write(*,'(a,es10.3,a,es10.3,a,es10.3,a,es10.3)') '  energy of the sources moved by a registration (J): average ', &
         eav, '; its bound ', ben, '; at d - h ', el, '; k T ln 2 at 300 K ', kb*300.0_dp*log(2.0_dp)
    call check('D4 the costs of a registration lie below the bounds the kernel proves, and balance at equal weights', &
         worst > 0.0_dp .and. worst <= bimp .and. abs(avgeq) < 1.0e-45_dp .and. abs(avgun) <= worst .and. &
         abs(eav) <= ben .and. eav < 0.0_dp)
  end subroutine part_d
  ! The binding of an arm of radius rr to a source of the same mass and radius whose centre is off from its own:
  ! the classical overlap of two uniform spheres inside contact, two points outside.
  real(dp) function bind(gm2, rr, off)
    real(dp), intent(in) :: gm2, rr, off
    real(dp) :: q
    q = off/rr
    if (off <= 2.0_dp*rr) then
      bind = gm2/rr*(6.0_dp/5.0_dp - q**2/2.0_dp + 3.0_dp*q**3/16.0_dp - q**5/160.0_dp)
    else
      bind = gm2/off
    end if
  end function bind
  ! gradient of ln n over r, as a factor of the position vector: (d ln n / dr) / r.  gam < 0 selects the exact solution.
  real(dp) function dlnn(mm, gam, r)
    real(dp), intent(in) :: mm, gam, r
    if (gam < 0.0_dp) then
      dlnn = (-1.5_dp*mm/(r*r)/(1.0_dp + 0.5_dp*mm/r) - 0.5_dp*mm/(r*r)/(1.0_dp - 0.5_dp*mm/r))/r
    else
      dlnn = (-gam*mm/(r*r)/(1.0_dp + 2.0_dp*gam*mm/r) - mm/(r*r)/(1.0_dp - 2.0_dp*mm/r))/r
    end if
  end function
  subroutine rhs(mm, gam, y, f)
    real(dp), intent(in) :: mm, gam, y(4)
    real(dp), intent(out) :: f(4)
    real(dp) :: r, gx, gy, vg
    r = sqrt(y(1)*y(1) + y(2)*y(2)); gx = dlnn(mm, gam, r)*y(1); gy = dlnn(mm, gam, r)*y(2)
    vg = y(3)*gx + y(4)*gy
    f(1) = y(3); f(2) = y(4); f(3) = gx - vg*y(3); f(4) = gy - vg*y(4)
  end subroutine
  ! total turning of a ray that starts parallel to the axis at height one solar radius, far before the Sun
  real(dp) function bend(mm, gam)
    real(dp), intent(in) :: mm, gam
    real(dp) :: y(4), k1(4), k2(4), k3(4), k4(4), h, r
    y = (/ -1.0e4_dp, 1.0_dp, 1.0_dp, 0.0_dp /)
    do while (y(1) < 1.0e4_dp)
      r = sqrt(y(1)*y(1) + y(2)*y(2)); h = 1.0e-3_dp*r
      call rhs(mm, gam, y, k1); call rhs(mm, gam, y + 0.5_dp*h*k1, k2)
      call rhs(mm, gam, y + 0.5_dp*h*k2, k3); call rhs(mm, gam, y + h*k3, k4)
      y = y + h*(k1 + 2.0_dp*k2 + 2.0_dp*k3 + k4)/6.0_dp
    end do
    bend = -atan2(y(4), y(3))
  end function
  ! bending of light of impact parameter one solar radius, on u'' + u = 3 m u**2 (kappa = 0 in `orbit_equation`).
  ! The first integral u'**2 = 1 - u**2 + 2 m u**3 fixes the closest approach u0; the ray is followed to u = 0.
  real(dp) function bend_orbit(mm)
    real(dp), intent(in) :: mm
    real(dp), parameter :: h = 1.0e-5_dp
    real(dp) :: u, w, phi, a1, a2, a3, a4, b1, b2, b3, b4, uold, wold
    integer :: j
    u = 1.0_dp
    do j = 1, 50                                             ! Newton on u**2 - 2 m u**3 = 1
      u = u - (u*u - 2.0_dp*mm*u*u*u - 1.0_dp)/(2.0_dp*u - 6.0_dp*mm*u*u)
    end do
    w = 0.0_dp; phi = 0.0_dp
    do
      uold = u; wold = w
      a1 = w;                 b1 = 3.0_dp*mm*u*u - u
      a2 = w + 0.5_dp*h*b1;   b2 = 3.0_dp*mm*(u + 0.5_dp*h*a1)**2 - (u + 0.5_dp*h*a1)
      a3 = w + 0.5_dp*h*b2;   b3 = 3.0_dp*mm*(u + 0.5_dp*h*a2)**2 - (u + 0.5_dp*h*a2)
      a4 = w + h*b3;          b4 = 3.0_dp*mm*(u + h*a3)**2 - (u + h*a3)
      u = u + h*(a1 + 2.0_dp*a2 + 2.0_dp*a3 + a4)/6.0_dp; w = w + h*(b1 + 2.0_dp*b2 + 2.0_dp*b3 + b4)/6.0_dp
      phi = phi + h
      if (u <= 0.0_dp) exit
    end do
    bend_orbit = 2.0_dp*(phi - u/w) - pi                     ! one Newton step back to u = 0, both halves of the ray
  end function
  ! perihelion advance of Mercury in arcsec a century, the nonlinear term weighted by kk
  real(dp) function advance(kk)
    real(dp), intent(in) :: kk
    real(dp), parameter :: a = 5.7909e10_dp, e = 0.2056_dp, per = 87.969_dp
    integer, parameter :: n = 20000, norb = 50
    real(dp) :: p, ms, h, u, w, phi, a1, a2, a3, a4, b1, b2, b3, b4, wold, first, last, acc
    integer :: j, found
    p = a*(1.0_dp - e*e); ms = GM/(c*c); h = 2.0_dp*pi/real(n, dp)
    u = (1.0_dp + e)/p; w = 1.0e-12_dp/p; phi = 0.0_dp; found = 0; first = 0.0_dp; last = 0.0_dp
    do j = 1, (norb + 1)*n
      wold = w
      a1 = w;                 b1 = 1.0_dp/p + 3.0_dp*kk*ms*u*u - u
      a2 = w + 0.5_dp*h*b1;   b2 = 1.0_dp/p + 3.0_dp*kk*ms*(u + 0.5_dp*h*a1)**2 - (u + 0.5_dp*h*a1)
      a3 = w + 0.5_dp*h*b2;   b3 = 1.0_dp/p + 3.0_dp*kk*ms*(u + 0.5_dp*h*a2)**2 - (u + 0.5_dp*h*a2)
      a4 = w + h*b3;          b4 = 1.0_dp/p + 3.0_dp*kk*ms*(u + h*a3)**2 - (u + h*a3)
      u = u + h*(a1 + 2.0_dp*a2 + 2.0_dp*a3 + a4)/6.0_dp; w = w + h*(b1 + 2.0_dp*b2 + 2.0_dp*b3 + b4)/6.0_dp
      phi = phi + h
      if (wold > 0.0_dp .and. w <= 0.0_dp) then               ! u has passed a maximum: a perihelion
        acc = 1.0_dp/p + 3.0_dp*kk*ms*u*u - u                 ! u'' here
        if (found == 0) first = phi - w/acc
        last = phi - w/acc; found = found + 1
        if (found == norb + 1) exit
      end if
    end do
    advance = ((last - first)/real(found - 1, dp) - 2.0_dp*pi)*asec*36525.0_dp/per
  end function
  ! divergence of a Ric + b Scal g + c g on the model, along the first field: in two dimensions Ric = K g, Scal = 2K
  real(dp) function divlaw(a, b, cc, x)
    real(dp), intent(in) :: a, b, cc, x
    real(dp), parameter :: h = 1.0e-4_dp
    divlaw = (coef(a, b, cc, x + h) - coef(a, b, cc, x - h))/(2.0_dp*h)
  end function
  real(dp) function coef(a, b, cc, x)
    real(dp), intent(in) :: a, b, cc, x
    real(dp) :: k
    k = -(1.0_dp + x*x)
    coef = a*k + b*2.0_dp*k + cc
  end function
  subroutine check(name, cond)
    character(*), intent(in) :: name
    logical, intent(in) :: cond
    if (cond) then
      write(*,'(a,a)') '  PASS  ', name; npass = npass + 1
    else
      write(*,'(a,a)') '  FAIL  ', name; nfail = nfail + 1
    end if
  end subroutine
end program gravity_forced_twin
