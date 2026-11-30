! Quantum_Mechanics_Twin_CC.f90 · numerical twin of SPHYS_Quantum_Mechanics_CC.lean
! RATIONALE. The kernel proves its statements for every state, every record, every setting and every distribution.
!   The twin proves nothing. It runs the same objects on numbers, by roads that share no formula with the proofs, and
!   it runs beside them the rivals the theorems exclude, which must fail where the theorems say they fail.
! DESIGN. Double precision and complex arithmetic, no library, a fixed linear congruential generator so that every
!   run prints the same.
!   A. Geometry before number: an overall phase applied to random states, read by random registrations; the two
!      frequencies of a registration in the plane against the squared cosine of the angle; the unit ball of states
!      against the product of the spreads of two registrations along perpendicular axes of the ball.
!   B. The state is not a wave in space: random products of one wave per site against the entangled pair, by their
!      largest overlap; the count of numbers a state needs against the count one wave per particle supplies; waves on
!      a continuous coordinate, product against sum of products, by the twist at random quadruples of points.
!   C. One circle: random weights and records; the distinguishability found as the best registration on the marker,
!      by a scan of directions; the visibility read from the counts behind the screen; a record made by a turn; every
!      marker registration against the trace norm; markers whose overlap carries a phase, scanned over the sphere of
!      complex directions; a registration on the paths themselves at random phases.
!   D. No collapse order: random pairs of events, apart in space or in time, and the frames that order them; the joint
!      table drawn by sampling, collapse first at one side and first at the other, for the pair and for a random table
!      of three by four outcomes with unequal marginals; the pair of B registered at random angles, its table built
!      from the amplitudes of the state, against the table of the pair and against the table of the opposite sign.
!   E. The eraser: random records and later registrations on the markers, the subsets summed against the count
!      unsorted; perpendicular markers registered along the diagonals, at equal and at unequal weights, and along the
!      angle whose squared tangent is the ratio of the weights; complex markers registered later along complex
!      directions, the partner built by Gram-Schmidt.
!   F. The law: a reversible law that writes each path into its own record, applied to their sum.
!   G. The count: one quantum at a beam splitter, sampled; classical waves of random intensity, split; thermal light,
!      its intensity of unbounded range, by quadrature of its distribution.
!   H. The joint table and gravity: every local table; the entangled pair at random settings; a superposed mass
!      registered, against the place a gravity sourced by the average would put it; random complex states of two
!      systems at random complex registrations, and unit vectors in six dimensions, against 2 sqrt 2.
!   I. The registration and the friend of Wigner: a laboratory whose record a reservoir holds in perpendicular copies,
!      read by random registrations on the laboratory alone, against the mixture of its outcomes and against copies
!      that overlap; the four-setting sum of a pair whose outcomes are registered, scanned over settings, against the
!      same pair unregistered.
!   J. Gravity reads the record: two masses of 1e-14 kg split by 250 micrometres, 450 micrometres apart, for 2.5 s,
!      the scale of the proposal of Bose and coauthors; mass one's interferometer phase from mass two under the source
!      rule, the mean field, quantized gravity built from the four branch phases, a rule under which an isolated mass
!      sources nothing, and the collapse of Penrose and Diosi for spheres of radius 1 micrometre and of a diamond
!      sphere of this mass (J1, J2); the momentum each run leaves and the self-pull of a branch (J3); the common force,
!      over random forces and bases (J4); the registration switch, with the energy of the sources a registration
!      moves (J5); and the separation of the source rule from the mean field at three splits (J6).
!   K. One mass, and the scale of the costs: the overlap energy of two uniform spheres by quadrature (K1); one mass of
!      1e-14 kg with an embedded spin of one, split as m = 0 and m = +1 by 250 micrometres, its source moved by the
!      average pull of its three levels, under the source rule, the mean field, quantized gravity, two levels and the
!      collapse of Penrose and Diosi (K2); the largest such phase an atom of rubidium 87 or a neutron could take,
!      against the energy of the Earth's pull across a centimetre (K3); the imbalance of a run and the energy a
!      registration moves at four splits against the kernel's bounds, and those bounds at the coherence length of a
!      kilogram at 300 K (K4); the delay of the switch by the light time (K5); the grains of a diamond, bare nuclei and
!      nuclei spread over their zero-point motion, the lattice's discreteness and the radius below which the grains
!      outweigh the continuum (K6); two splits of one body, m = 0 with m = +1 and m = +1 with m = -1, under the trace,
!      under the average over the filled levels alone, and under the mean field (K7).
!   L. The frequency rule, the values, the ledger and the law: the protocol of Frauchiger and Renner, its four weights
!      built from amplitudes and set against random nonnegative ledgers of its sixteen joint records (L1); the
!      eighteen rays and nine tetrads of the parity proof of Kochen and Specker, every assignment of 0 and 1 tried, and
!      each tetrad dropped in turn (L2); a unitary and an antiunitary law in C^4 on random pairs of unit vectors,
!      against a conjugation of one coordinate (L3); one qubit, whose frames admit a weight that is no quadratic
!      form (L4); and the functions of a seat of points, random linear maps set against the function of each single
!      point, beside the derivative and the variable on the polynomials, where no single point is read (L5); the
!      registered protocol of Frauchiger and Renner, its four weights from the mixture of its registered states set
!      against a table of its sixteen records (L6); and a system of two outcomes carried with a marker, the rule on
!      the product summed over a frame of the marker against the squared overlap of the system (L7).
! NON-NEGOTIABLE. No formula of a theorem is entered as its own check: amplitudes are added as complex numbers and
!   squared, maxima are found by scanning, tables are drawn by sampling. A check that cannot fail is not counted.
! RISKS. Floating point and sampling: tolerances are printed with every check. The generator is not cryptographic and
!   need not be.
program quantum_mechanics_twin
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
  call part_f()
  call part_g()
  call part_h()
  call part_i()
  call part_j()
  call part_k()
  call part_k_grains()
  call part_l()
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

  complex(dp) function crnd()
    crnd = cmplx(2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp, dp)
  end function crnd

  subroutine fringe(w1, w2, m1, m2, vis)
    ! The count behind the screen, |sqrt(w1) m1 + exp(i phi) sqrt(w2) m2|^2 summed over the marker, on a grid of
    ! phases; the visibility is (max - min) / (max + min).
    real(dp), intent(in) :: w1, w2, m1(2), m2(2)
    real(dp), intent(out) :: vis
    integer :: k
    real(dp) :: phi, cmax, cmin, cnt
    complex(dp) :: amp(2)
    cmax = -1.0_dp; cmin = 1.0e30_dp
    do k = 0, 7200
      phi = 2.0_dp * pi * real(k, dp) / 7200.0_dp
      amp = sqrt(w1) * m1 + exp(cmplx(0.0_dp, phi, dp)) * sqrt(w2) * m2
      cnt = sum(abs(amp) ** 2)
      cmax = max(cmax, cnt); cmin = min(cmin, cnt)
    end do
    vis = (cmax - cmin) / (cmax + cmin)
  end subroutine fringe

  real(dp) function best_guess(w1, w2, m1, m2)
    ! The distinguishability of the record: the best registration on the marker, a direction e, scores
    ! P(path 1 and e) + P(path 2 and not e) - P(path 1 and not e) - P(path 2 and e). Found by a scan and a refinement.
    real(dp), intent(in) :: w1, w2, m1(2), m2(2)
    integer :: k, pass
    real(dp) :: a, best, abest, lo, hi, sc, wd
    best = -1.0e30_dp; abest = 0.0_dp; lo = 0.0_dp; hi = pi
    do pass = 1, 4
      do k = 0, 20000
        a = lo + (hi - lo) * real(k, dp) / 20000.0_dp
        sc = guess_score(w1, w2, m1, m2, a)
        if (sc > best) then
          best = sc; abest = a
        end if
      end do
      wd = (hi - lo) / 10000.0_dp; lo = abest - wd; hi = abest + wd
    end do
    best_guess = best
  end function best_guess

  real(dp) function guess_score(w1, w2, m1, m2, ang)
    ! Register the marker along e = (cos ang, sin ang) and guess path one on e, path two otherwise.
    real(dp), intent(in) :: w1, w2, m1(2), m2(2), ang
    real(dp) :: e(2), p1e, p2e
    e = [cos(ang), sin(ang)]
    p1e = w1 * dot_product(e, m1) ** 2; p2e = w2 * dot_product(e, m2) ** 2
    guess_score = p1e + (w2 - p2e) - (w1 - p1e) - p2e
  end function guess_score

  subroutine part_a()
    integer :: i
    real(dp) :: th, worst, x, y, al, f1, f2, sworst, cworst, bx, by, bz, r, minball
    complex(dp) :: z(2), u(2), ph, a0, a1
    worst = 0.0_dp
    do i = 1, 100000
      z = [crnd(), crnd()]; z = z / sqrt(sum(abs(z) ** 2))
      u = [crnd(), crnd()]; u = u / sqrt(sum(abs(u) ** 2))
      th = 2.0_dp * pi * rnd(); ph = exp(cmplx(0.0_dp, th, dp))
      a0 = sum(conjg(u) * z); a1 = sum(conjg(u) * (ph * z))
      worst = max(worst, abs(abs(a1) ** 2 - abs(a0) ** 2))
    end do
    write (*, '(a, es9.2)') '  overall phase, 100000 random states and registrations: largest change of a frequency ', worst
    call check(worst < 1.0e-14_dp, 'A1 no registration reads the overall phase')
    sworst = 0.0_dp; cworst = 0.0_dp
    do i = 1, 100000
      al = 2.0_dp * pi * rnd(); x = cos(al); y = sin(al); th = 2.0_dp * pi * rnd()
      f1 = (cos(th) * x + sin(th) * y) ** 2; f2 = (-sin(th) * x + cos(th) * y) ** 2
      sworst = max(sworst, abs(f1 + f2 - 1.0_dp)); cworst = max(cworst, abs(f1 - cos(th - al) ** 2))
    end do
    write (*, '(a, es9.2, a, es9.2)') '  registrations in the plane: largest |f1 + f2 - 1| ', sworst, &
      '; largest |f1 - cos^2(angle)| ', cworst
    call check(sworst < 1.0e-14_dp .and. cworst < 1.0e-14_dp, &
      'A2 the frequencies are squared cosines of angles and sum to one')
    minball = 1.0e30_dp
    do i = 1, 100000
      bx = 2.0_dp * rnd() - 1.0_dp; by = 2.0_dp * rnd() - 1.0_dp; bz = 2.0_dp * rnd() - 1.0_dp
      r = bx * bx + by * by + bz * bz
      if (r > 1.0_dp) cycle
      minball = min(minball, (1.0_dp - bx * bx) * (1.0_dp - bz * bz) - by * by)
    end do
    write (*, '(a, es10.2)') '  states in the unit ball: least (1 - x^2)(1 - z^2) - y^2 ', minball
    call check(minball >= -1.0e-15_dp, 'A3 the product of the spreads is at least y^2: the uncertainty is the ball')
  end subroutine part_a

  subroutine part_b()
    integer :: i, n, d
    real(dp) :: a(2), b(2), best, ov, tw, twmax
    logical :: ok
    best = 0.0_dp; twmax = 0.0_dp
    do i = 1, 200000
      a = [2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp]; a = a / sqrt(sum(a * a))
      b = [2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp]; b = b / sqrt(sum(b * b))
      ov = ((a(1) * b(1) + a(2) * b(2)) / sqrt(2.0_dp)) ** 2
      best = max(best, ov)
      tw = (a(1) * b(1)) * (a(2) * b(2)) - (a(1) * b(2)) * (a(2) * b(1))
      twmax = max(twmax, abs(tw))
    end do
    write (*, '(a, f10.7, a, es9.2, a, f5.2)') '  200000 products of one wave per site: best squared overlap with the pair ', &
      best, '; largest twist ', twmax, '; twist of the pair ', 0.5_dp
    call check(best <= 0.5_dp + 1.0e-12_dp .and. best > 0.4999_dp .and. twmax < 1.0e-15_dp, &
      'B1 no pair of single waves is the entangled pair: the best reaches one half and no more')
    ok = .true.
    write (*, '(a)') '  numbers needed, n particles on d sites: state d^n against one wave each n d'
    do d = 2, 3
      do n = 1, 10
        if (n >= 3 .and. .not. (d ** n > n * d)) ok = .false.
      end do
      write (*, '(a, i0, a, i0, a, i0, a, i0, a, i0, a, i0)') '    d = ', d, ': n = 3: ', d ** 3, ' against ', 3 * d, &
        '; n = 10: ', d ** 10, ' against ', 10 * d
    end do
    call check(ok, 'B2 from three particles on, the state outgrows every assignment of one wave per particle')
    call part_b3()
  end subroutine part_b

  subroutine part_b3()
    ! Waves on a continuous coordinate: f, g, f2, g2 random sums of five cosines on [0, 1]. The product f(x) g(y) is
    ! sampled at 100000 random quadruples of points; the sum f(x) g(y) + f2(x) g2(y), the rival, at the same points.
    integer :: i
    real(dp) :: cf(5, 4), pf(5, 4), x0, x1, y0, y1, tp, te, tpmax, temax
    do i = 1, 5
      cf(i, :) = [2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp]
      pf(i, :) = [2.0_dp * pi * rnd(), 2.0_dp * pi * rnd(), 2.0_dp * pi * rnd(), 2.0_dp * pi * rnd()]
    end do
    tpmax = 0.0_dp; temax = 0.0_dp
    do i = 1, 100000
      x0 = rnd(); x1 = rnd(); y0 = rnd(); y1 = rnd()
      tp = wave5(cf, pf, 1, x0) * wave5(cf, pf, 2, y0) * (wave5(cf, pf, 1, x1) * wave5(cf, pf, 2, y1)) &
        - wave5(cf, pf, 1, x0) * wave5(cf, pf, 2, y1) * (wave5(cf, pf, 1, x1) * wave5(cf, pf, 2, y0))
      te = pair5(cf, pf, x0, y0) * pair5(cf, pf, x1, y1) - pair5(cf, pf, x0, y1) * pair5(cf, pf, x1, y0)
      tpmax = max(tpmax, abs(tp)); temax = max(temax, abs(te))
    end do
    write (*, '(a, es9.2, a, f9.4)') '  waves on a continuous coordinate, 100000 quadruples of points: ' // &
      'largest twist of a product ', tpmax, '; of a sum of two products (the rival) ', temax
    call check(tpmax < 1.0e-13_dp .and. temax > 0.1_dp, &
      'B3 in continuous space a pair of waves has no twist at any four points; an entangled state has one')
  end subroutine part_b3

  real(dp) function wave5(cf, pf, j, x)
    ! A wave on [0, 1]: the sum of five cosines with coefficients cf(:, j) and phases pf(:, j).
    real(dp), intent(in) :: cf(5, 4), pf(5, 4), x
    integer, intent(in) :: j
    integer :: k
    wave5 = 0.0_dp
    do k = 1, 5
      wave5 = wave5 + cf(k, j) * cos(real(k, dp) * 2.0_dp * pi * x + pf(k, j))
    end do
  end function wave5

  real(dp) function pair5(cf, pf, x, y)
    ! The rival: a sum of two products of waves, an entangled state on two continuous coordinates.
    real(dp), intent(in) :: cf(5, 4), pf(5, 4), x, y
    pair5 = wave5(cf, pf, 1, x) * wave5(cf, pf, 2, y) + wave5(cf, pf, 3, x) * wave5(cf, pf, 4, y)
  end function pair5

  subroutine part_c()
    integer :: i, ninter
    real(dp) :: w1, w2, th, m1(2), m2(2), v, dd, worst, pv, pworst, vt, vback, turnworst, cworst
    worst = 0.0_dp; pworst = -1.0_dp; ninter = 0; cworst = 0.0_dp
    do i = 1, 400
      w1 = rnd(); w2 = 1.0_dp - w1; th = pi * rnd()
      m1 = [1.0_dp, 0.0_dp]; m2 = [cos(th), sin(th)]
      call fringe(w1, w2, m1, m2, v)
      dd = best_guess(w1, w2, m1, m2)
      worst = max(worst, abs(dd * dd + v * v - 1.0_dp))
      cworst = max(cworst, abs(v - 2.0_dp * sqrt(w1 * w2) * abs(cos(th))))
      pv = (w1 - w2) ** 2 + v * v; pworst = max(pworst, pv)
      if (v > 0.05_dp .and. v < 0.95_dp .and. dd > 0.05_dp .and. dd < 0.95_dp) ninter = ninter + 1
    end do
    write (*, '(a, es9.2, a, i0, a)') '  400 random records: largest |D^2 + V^2 - 1| ', worst, '; ', ninter, &
      ' of 400 strictly between wave and particle'
    write (*, '(a, es9.2)') '  the same records: largest |contrast of the counts - 2 sqrt(w1 w2) |c|| ', cworst
    call check(worst < 1.0e-9_dp .and. ninter > 100 .and. cworst < 1.0e-9_dp, &
      'C1 duality is one circle: D^2 + V^2 = 1, and most records sit between the two ends')
    write (*, '(a, f10.7)') '  largest P^2 + V^2 over the same records ', pworst
    call check(pworst <= 1.0_dp + 1.0e-9_dp, 'C2 predictability and fringe share the circle: P^2 + V^2 <= 1')
    turnworst = 0.0_dp
    do i = 0, 90
      th = pi / 2.0_dp * real(i, dp) / 90.0_dp
      call fringe(0.5_dp, 0.5_dp, [1.0_dp, 0.0_dp], [cos(th), sin(th)], vt)
      turnworst = max(turnworst, abs(vt - abs(cos(th))))
    end do
    call fringe(0.5_dp, 0.5_dp, [1.0_dp, 0.0_dp], [1.0_dp, 0.0_dp], vback)
    write (*, '(a, es9.2, a, f10.7)') '  a record made by turning the marker: largest |V - |cos th|| ', turnworst, &
      '; turned back, V = ', vback
    call check(turnworst < 1.0e-6_dp .and. abs(vback - 1.0_dp) < 1.0e-12_dp, &
      'C3 a turn of the marker, reversible and releasing nothing, dims the fringe; turning back restores it')
    call part_c456()
  end subroutine part_c

  subroutine part_c456()
    integer :: i, k
    real(dp) :: a, b, d, ang, cc, ss, mg, bound, worst, best, gap, w1, w2, phi, cr, ci, sv, v, dd, cworst, pworst
    complex(dp) :: m1(2), m2(2), amp(2)
    real(dp) :: cmax, cmin, cnt
    ! C4: margins of guessing by a registration along (cos ang, sin ang), against tr^2 - 4 det; and the best of a scan.
    worst = -1.0e30_dp; gap = 0.0_dp
    do i = 1, 100000
      a = 2.0_dp * rnd() - 1.0_dp; b = 2.0_dp * rnd() - 1.0_dp; d = 2.0_dp * rnd() - 1.0_dp
      ang = 2.0_dp * pi * rnd(); cc = cos(ang); ss = sin(ang)
      mg = 2.0_dp * (a * cc * cc + 2.0_dp * b * cc * ss + d * ss * ss) - (a + d)
      bound = (a + d) ** 2 - 4.0_dp * (a * d - b * b)
      worst = max(worst, mg * mg - bound)
      if (i <= 200) then
        best = 0.0_dp
        do k = 0, 200000
          ang = pi * real(k, dp) / 200000.0_dp; cc = cos(ang); ss = sin(ang)
          mg = 2.0_dp * (a * cc * cc + 2.0_dp * b * cc * ss + d * ss * ss) - (a + d)
          best = max(best, mg * mg)
        end do
        gap = max(gap, (bound - best) / max(bound, 1.0e-12_dp))
      end if
    end do
    write (*, '(a, es10.2, a, es9.2)') '  marker registrations, 100000 random: largest margin^2 - (tr^2 - 4 det) ', worst, &
      '; best of a scan short of the bound by at most ', gap
    call check(worst <= 1.0e-12_dp .and. gap < 1.0e-8_dp, &
      'C4 no registration of the marker guesses the path better than the trace norm, and the best reaches it')
    ! C5: markers whose overlap carries a phase. V from the counts with complex amplitudes; D by scanning registrations
    ! of the marker over the whole sphere of complex directions. Tolerance 1e-8: the 72000-step phase grid reads the
    ! fringe's extremes to V (2 pi / 72000)^2 / 8, about 1e-9, and D^2 + V^2 carries it twice.
    cworst = 0.0_dp
    do i = 1, 60
      w1 = rnd(); w2 = 1.0_dp - w1
      cr = 2.0_dp * rnd() - 1.0_dp; ci = 2.0_dp * rnd() - 1.0_dp; sv = rnd()
      cc = sqrt(cr * cr + ci * ci + sv * sv); cr = cr / cc; ci = ci / cc; sv = sv / cc
      m1 = [(1.0_dp, 0.0_dp), (0.0_dp, 0.0_dp)]; m2 = [cmplx(cr, ci, dp), cmplx(sv, 0.0_dp, dp)]
      cmax = -1.0_dp; cmin = 1.0e30_dp
      do k = 0, 72000
        phi = 2.0_dp * pi * real(k, dp) / 72000.0_dp
        amp = sqrt(w1) * m1 + exp(cmplx(0.0_dp, phi, dp)) * sqrt(w2) * m2
        cnt = sum(abs(amp) ** 2); cmax = max(cmax, cnt); cmin = min(cmin, cnt)
      end do
      v = (cmax - cmin) / (cmax + cmin)
      dd = guess_complex(w1, w2, m1, m2)
      cworst = max(cworst, abs(dd * dd + v * v - 1.0_dp))
    end do
    write (*, '(a, es9.2)') '  60 markers with a phase on the overlap: largest |D^2 + V^2 - 1| ', cworst
    call check(cworst < 1.0e-8_dp, 'C5 the circle holds when the overlap carries a phase')
    ! C6: the path registration against the relative phase.
    pworst = 0.0_dp
    do i = 1, 100000
      w2 = rnd(); phi = 2.0_dp * pi * rnd()
      pworst = max(pworst, abs(abs(sqrt(w2) * exp(cmplx(0.0_dp, phi, dp))) ** 2 - w2))
    end do
    write (*, '(a, es9.2)') '  path registration at 100000 random phases: largest change of its frequency ', pworst
    call check(pworst < 1.0e-14_dp, 'C6 a registration on the paths themselves does not read the relative phase')
  end subroutine part_c456

  real(dp) function guess_complex(w1, w2, m1, m2)
    ! Best margin of guessing the path from a registration of the marker along e = cos t b1 + exp(i u) sin t b2,
    ! scanned and refined over the sphere of complex directions in two charts: b = the standard pair, and b = the
    ! diagonal pair. Each chart is singular at its own poles, where u is not read; no direction is a pole of both, so
    ! the larger of the two refined maxima is never lost to a coordinate singularity.
    real(dp), intent(in) :: w1, w2
    complex(dp), intent(in) :: m1(2), m2(2)
    integer :: j, k, pass, chart
    real(dp) :: t, u, sc, best, cbest, tb, ub, tlo, thi, ulo, uhi, wt, wu, r2
    complex(dp) :: b1(2), b2(2)
    r2 = 1.0_dp / sqrt(2.0_dp); best = -1.0e30_dp
    do chart = 1, 2
      if (chart == 1) then
        b1 = [(1.0_dp, 0.0_dp), (0.0_dp, 0.0_dp)]; b2 = [(0.0_dp, 0.0_dp), (1.0_dp, 0.0_dp)]
      else
        b1 = [cmplx(r2, 0.0_dp, dp), cmplx(r2, 0.0_dp, dp)]; b2 = [cmplx(r2, 0.0_dp, dp), cmplx(-r2, 0.0_dp, dp)]
      end if
      cbest = -1.0e30_dp; tb = 0.0_dp; ub = 0.0_dp
      tlo = 0.0_dp; thi = pi / 2.0_dp; ulo = 0.0_dp; uhi = 2.0_dp * pi
      do pass = 1, 5
        do j = 0, 300
          t = tlo + (thi - tlo) * real(j, dp) / 300.0_dp
          do k = 0, 300
            u = ulo + (uhi - ulo) * real(k, dp) / 300.0_dp
            sc = score_cplx(w1, w2, m1, m2, cos(t) * b1 + exp(cmplx(0.0_dp, u, dp)) * sin(t) * b2)
            if (sc > cbest) then
              cbest = sc; tb = t; ub = u
            end if
          end do
        end do
        wt = (thi - tlo) / 30.0_dp; wu = (uhi - ulo) / 30.0_dp
        tlo = tb - wt; thi = tb + wt; ulo = ub - wu; uhi = ub + wu
      end do
      best = max(best, cbest)
    end do
    guess_complex = best
  end function guess_complex

  real(dp) function score_cplx(w1, w2, m1, m2, e)
    ! Margin of guessing path 1 on e and path 2 on the perpendicular outcome: P(1, e) + P(2, not e) - P(1, not e)
    ! - P(2, e), each P read as a weight times the squared modulus of a complex overlap.
    real(dp), intent(in) :: w1, w2
    complex(dp), intent(in) :: m1(2), m2(2), e(2)
    real(dp) :: p1e, p2e
    p1e = w1 * abs(dot_product(e, m1)) ** 2; p2e = w2 * abs(dot_product(e, m2)) ** 2
    score_cplx = p1e + (w2 - p2e) - (w1 - p1e) - p2e
  end function score_cplx

  subroutine part_d()
    integer :: i, k, nflip, nspace, ntime, ntflip, na, nb, nfast
    real(dp) :: t, x, u, tb, x1, y1, cxy, pa, pab, fa(2, 2), fb(2, 2), ex(2, 2), dev, sig, marg, umax, need
    integer :: a, b, n
    ! A pair apart in space is reversed by any frame faster than t/|x| toward it. The grid of speeds ends at umax, so a
    ! pair whose reversal speed is above umax is counted apart: it needs a faster frame, not a different law.
    nflip = 0; nspace = 0; ntime = 0; ntflip = 0; nfast = 0
    umax = -0.9995_dp + 1.999_dp * 1999.0_dp / 2000.0_dp
    do i = 1, 10000
      t = rnd(); x = 2.0_dp * rnd() - 1.0_dp
      if (abs(x) > t) then
        nspace = nspace + 1
        need = t / abs(x)
        if (need >= umax) nfast = nfast + 1
        do k = 1, 1999
          u = -0.9995_dp + 1.999_dp * real(k, dp) / 2000.0_dp
          tb = (t - u * x) / sqrt(1.0_dp - u * u)
          if (tb < 0.0_dp) then
            nflip = nflip + 1; exit
          end if
        end do
      else
        ntime = ntime + 1
        do k = 1, 1999
          u = -0.9995_dp + 1.999_dp * real(k, dp) / 2000.0_dp
          tb = (t - u * x) / sqrt(1.0_dp - u * u)
          if (tb < 0.0_dp) then
            ntflip = ntflip + 1; exit
          end if
        end do
      end if
    end do
    write (*, '(a, i0, a, i0, a, i0, a, i0)') '  pairs apart in space: ', nflip, ' of ', nspace, &
      ' reversed by some frame; pairs apart in time: ', ntflip, ' of ', ntime
    write (*, '(a, i0, a, f10.7)') '  pairs apart in space not reversed on the grid, each needing a speed above its largest: ', &
      nfast, '; largest speed on the grid ', umax
    call check(nflip + nfast == nspace .and. ntflip == 0, &
      'D1 every frame orders a time-like pair one way; a space-like pair is ordered both ways')
    x1 = 0.3_dp; y1 = 1.1_dp; cxy = cos(x1 - y1); n = 1000000
    fa = 0.0_dp; fb = 0.0_dp
    do i = 1, n
      ! collapse first at the near side
      if (rnd() < 0.5_dp) then
        a = 1
      else
        a = -1
      end if
      pab = (1.0_dp + real(a, dp) * cxy) / 2.0_dp
      if (rnd() < pab) then
        b = 1
      else
        b = -1
      end if
      na = (3 - a) / 2; nb = (3 - b) / 2; fa(na, nb) = fa(na, nb) + 1.0_dp
      ! collapse first at the far side
      if (rnd() < 0.5_dp) then
        b = 1
      else
        b = -1
      end if
      pa = (1.0_dp + real(b, dp) * cxy) / 2.0_dp
      if (rnd() < pa) then
        a = 1
      else
        a = -1
      end if
      na = (3 - a) / 2; nb = (3 - b) / 2; fb(na, nb) = fb(na, nb) + 1.0_dp
    end do
    fa = fa / real(n, dp); fb = fb / real(n, dp)
    do a = 1, 2
      do b = 1, 2
        ex(a, b) = (1.0_dp + real(3 - 2 * a, dp) * real(3 - 2 * b, dp) * cxy) / 4.0_dp
      end do
    end do
    dev = max(maxval(abs(fa - ex)), maxval(abs(fb - ex))); sig = 5.0_dp * sqrt(0.25_dp / real(n, dp))
    marg = max(abs(fa(1, 1) + fa(1, 2) - 0.5_dp), abs(fb(1, 1) + fb(1, 2) - 0.5_dp))
    write (*, '(a, es9.2, a, es9.2, a, es9.2)') '  joint table, 1000000 pairs, either collapse order: largest deviation ', &
      dev, ' (five sigma ', sig, '); near marginal off one half by ', marg
    call check(dev < sig .and. marg < sig, &
      'D2 both collapse orders draw one table, and the near count does not see the far setting')
    call part_d3()
    call part_d4()
  end subroutine part_d

  subroutine part_d3()
    ! A random joint table of three near outcomes and four far outcomes, unequal marginals. 1000000 pairs drawn near side
    ! first (marginal, then conditional) and as many far side first; both frequency tables against the table.
    integer :: i, ia, ib, n
    real(dp) :: tab(3, 4), pa(3), pb(4), fa(3, 4), fb(3, 4), dev, sig, s
    s = 0.0_dp
    do ia = 1, 3
      do ib = 1, 4
        tab(ia, ib) = rnd() ** 2 + 0.01_dp; s = s + tab(ia, ib)
      end do
    end do
    tab = tab / s; pa = sum(tab, dim=2); pb = sum(tab, dim=1); n = 1000000; fa = 0.0_dp; fb = 0.0_dp
    do i = 1, n
      ia = draw_index(pa); ib = draw_index(tab(ia, :) / pa(ia)); fa(ia, ib) = fa(ia, ib) + 1.0_dp
      ib = draw_index(pb); ia = draw_index(tab(:, ib) / pb(ib)); fb(ia, ib) = fb(ia, ib) + 1.0_dp
    end do
    fa = fa / real(n, dp); fb = fb / real(n, dp)
    dev = max(maxval(abs(fa - tab)), maxval(abs(fb - tab))); sig = 5.0_dp * sqrt(0.25_dp / real(n, dp))
    write (*, '(a, f7.4, a, f7.4, a, es9.2, a, es9.2, a)') '  a 3 by 4 joint table, marginals from ', minval(pa), ' to ', &
      maxval(pa), ': both collapse orders within ', dev, ' of it (five sigma ', sig, ')'
    call check(dev < sig .and. abs(maxval(pa) - minval(pa)) > 0.01_dp, &
      'D3 every joint table, unequal marginals included, is drawn the same by both collapse orders')
  end subroutine part_d3

  subroutine part_d4()
    ! The pair of B, psi_00 = psi_11 = 1/sqrt 2, registered near along the direction at angle al (outcome +1, and -1
    ! along its perpendicular) and far at angle be, for 1000 random angles. Each cell is the squared amplitude of the
    ! pair of directions in the state, summed over the four components; it is set against (1 + ab cos(x - y))/4 at the
    ! settings x = 2 al, y = 2 be, and against the rival of the opposite sign, (1 - ab cos(x - y))/4.
    integer :: i, ia, ib, j, k
    real(dp) :: al, be, psi(2, 2), u(2, 2), v(2, 2), amp, pr, dev, rdev, cdev, cr, sa, sb
    psi = 0.0_dp; psi(1, 1) = 1.0_dp / sqrt(2.0_dp); psi(2, 2) = 1.0_dp / sqrt(2.0_dp)
    dev = 0.0_dp; rdev = 0.0_dp; cdev = 0.0_dp
    do i = 1, 1000
      al = 2.0_dp * pi * rnd(); be = 2.0_dp * pi * rnd()
      u(:, 1) = [cos(al), sin(al)]; u(:, 2) = [-sin(al), cos(al)]
      v(:, 1) = [cos(be), sin(be)]; v(:, 2) = [-sin(be), cos(be)]
      cr = 0.0_dp
      do ia = 1, 2
        do ib = 1, 2
          amp = 0.0_dp
          do j = 1, 2
            do k = 1, 2
              amp = amp + u(j, ia) * v(k, ib) * psi(j, k)
            end do
          end do
          pr = amp ** 2; sa = real(3 - 2 * ia, dp); sb = real(3 - 2 * ib, dp)
          dev = max(dev, abs(pr - (1.0_dp + sa * sb * cos(2.0_dp * al - 2.0_dp * be)) / 4.0_dp))
          rdev = max(rdev, abs(pr - (1.0_dp - sa * sb * cos(2.0_dp * al - 2.0_dp * be)) / 4.0_dp))
          cr = cr + sa * sb * pr
        end do
      end do
      cdev = max(cdev, abs(cr - cos(2.0_dp * al - 2.0_dp * be)))
    end do
    write (*, '(a, es9.2, a, es9.2, a, f8.5)') '  the pair registered at 1000 random angles: table off (1 + ab cos)/4 by ', &
      dev, '; correlation off cos(x - y) by ', cdev, '; the opposite sign (the rival) off by ', rdev
    call check(dev < 1.0e-15_dp .and. cdev < 1.0e-14_dp .and. rdev > 0.4_dp, &
      'D4 the pair, registered, draws the joint table with correlation cos(x - y); the opposite sign fails')
  end subroutine part_d4

  integer function draw_index(pr)
    ! One draw from a finite distribution pr by its running sum.
    real(dp), intent(in) :: pr(:)
    real(dp) :: r, acc
    integer :: j
    r = rnd(); acc = 0.0_dp; draw_index = size(pr)
    do j = 1, size(pr)
      acc = acc + pr(j)
      if (r < acc) then
        draw_index = j; return
      end if
    end do
  end function draw_index

  subroutine part_e()
    integer :: i, k
    real(dp) :: w1, w2, a1, a2, th, phi, m1(2), m2(2), uu(2), vv(2), worst, s1, s2, tot, sumsub, flat, vsub, &
      smax, smin, cmax, cmin, c
    complex(dp) :: ph
    worst = 0.0_dp
    do i = 1, 2000
      w1 = rnd(); w2 = 1.0_dp - w1; a1 = 2.0_dp * pi * rnd(); a2 = 2.0_dp * pi * rnd(); th = 2.0_dp * pi * rnd()
      m1 = [cos(a1), sin(a1)]; m2 = [cos(a2), sin(a2)]
      uu = [cos(th), sin(th)]; vv = [-sin(th), cos(th)]
      do k = 0, 36
        phi = 2.0_dp * pi * real(k, dp) / 36.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
        s1 = abs(sqrt(w1) * dot_product(uu, m1) + ph * sqrt(w2) * dot_product(uu, m2)) ** 2
        s2 = abs(sqrt(w1) * dot_product(vv, m1) + ph * sqrt(w2) * dot_product(vv, m2)) ** 2
        tot = sum(abs(sqrt(w1) * m1 + ph * sqrt(w2) * m2) ** 2)
        worst = max(worst, abs(s1 + s2 - tot))
      end do
    end do
    write (*, '(a, es9.2)') '  2000 records, later registrations at random angles: largest |sorted sum - unsorted| ', worst
    call check(worst < 1.0e-14_dp, 'E1 a later registration sorts the counts and moves no total')
    m1 = [1.0_dp, 0.0_dp]; m2 = [0.0_dp, 1.0_dp]; c = 1.0_dp / sqrt(2.0_dp)
    uu = [c, c]; vv = [-c, c]
    smax = -1.0_dp; smin = 1.0e30_dp; cmax = -1.0_dp; cmin = 1.0e30_dp; flat = 0.0_dp; sumsub = 0.0_dp
    do k = 0, 3600
      phi = 2.0_dp * pi * real(k, dp) / 3600.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
      s1 = abs(sqrt(0.5_dp) * dot_product(uu, m1) + ph * sqrt(0.5_dp) * dot_product(uu, m2)) ** 2
      s2 = abs(sqrt(0.5_dp) * dot_product(vv, m1) + ph * sqrt(0.5_dp) * dot_product(vv, m2)) ** 2
      tot = sum(abs(sqrt(0.5_dp) * m1 + ph * sqrt(0.5_dp) * m2) ** 2)
      flat = max(flat, abs(tot - 1.0_dp)); smax = max(smax, s1); smin = min(smin, s1)
      cmax = max(cmax, s2); cmin = min(cmin, s2); sumsub = max(sumsub, abs(s1 + s2 - tot))
      if (k == 0) write (*, '(a, f8.5, a, f8.5)') '    at phase 0 the subsets count ', s1, ' and ', s2
    end do
    vsub = (smax - smin) / (smax + smin)
    write (*, '(a, es9.2, a, f8.5, a, f8.5)') '  perpendicular markers: total off flat by ', flat, &
      '; diagonal subset visibility ', vsub, ' and ', (cmax - cmin) / (cmax + cmin)
    call check(flat < 1.0e-14_dp .and. abs(vsub - 1.0_dp) < 1.0e-9_dp .and. sumsub < 1.0e-14_dp, &
      'E2 the total is flat; the erased subsets carry whole fringes of opposite sign that sum to it')
    call part_e3()
  end subroutine part_e

  subroutine part_e3()
    ! Perpendicular markers at 200 random unequal weights, registered later along the diagonals: the contrast of each
    ! subset, (max - min)/(max + min) over 3600 phases, against 2 sqrt(w1 w2); the rival is a whole fringe, contrast 1.
    integer :: i, k
    real(dp) :: w1, w2, phi, s1, s2, smax, smin, cmax, cmin, dev, least, c
    complex(dp) :: ph
    c = 1.0_dp / sqrt(2.0_dp); dev = 0.0_dp; least = 1.0_dp
    do i = 1, 200
      w1 = 0.05_dp + 0.9_dp * rnd(); w2 = 1.0_dp - w1
      smax = -1.0_dp; smin = 1.0e30_dp; cmax = -1.0_dp; cmin = 1.0e30_dp
      do k = 0, 3600
        phi = 2.0_dp * pi * real(k, dp) / 3600.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
        s1 = abs(sqrt(w1) * c + ph * sqrt(w2) * c) ** 2
        s2 = abs(sqrt(w1) * (-c) + ph * sqrt(w2) * c) ** 2
        smax = max(smax, s1); smin = min(smin, s1); cmax = max(cmax, s2); cmin = min(cmin, s2)
      end do
      dev = max(dev, abs((smax - smin) / (smax + smin) - 2.0_dp * sqrt(w1 * w2)), &
        abs((cmax - cmin) / (cmax + cmin) - 2.0_dp * sqrt(w1 * w2)))
      least = min(least, (smax - smin) / (smax + smin))
    end do
    write (*, '(a, es9.2, a, f8.5)') '  200 unequal weights, erased subsets: contrast off 2 sqrt(w1 w2) by ', dev, &
      '; least contrast ', least
    call check(dev < 1.0e-12_dp .and. least < 0.9_dp, &
      'E3 each erased subset has the contrast of the weights, whole only at equal weights')
    call part_e4()
  end subroutine part_e3

  subroutine part_e4()
    ! 200 random unequal weights, perpendicular markers registered later along the direction at angle th with
    ! tan^2 th = w1/w2 instead of the diagonals: the first subset's contrast over 3600 phases, against one, a whole
    ! fringe; the total, summed over both subsets, against the flat count.
    integer :: i, k
    real(dp) :: w1, w2, th, phi, s1, s2, smax, smin, least, flat, x1, x2, y1, y2
    complex(dp) :: ph
    least = 2.0_dp; flat = 0.0_dp
    do i = 1, 200
      w1 = 0.05_dp + 0.9_dp * rnd(); w2 = 1.0_dp - w1; th = atan(sqrt(w1 / w2))
      x1 = cos(th); x2 = sin(th); y1 = -sin(th); y2 = cos(th)
      smax = -1.0_dp; smin = 1.0e30_dp
      do k = 0, 3600
        phi = 2.0_dp * pi * real(k, dp) / 3600.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
        s1 = abs(sqrt(w1) * x1 + ph * sqrt(w2) * x2) ** 2
        s2 = abs(sqrt(w1) * y1 + ph * sqrt(w2) * y2) ** 2
        smax = max(smax, s1); smin = min(smin, s1); flat = max(flat, abs(s1 + s2 - 1.0_dp))
      end do
      least = min(least, (smax - smin) / (smax + smin))
    end do
    write (*, '(a, f13.10, a, es9.2)') '  200 unequal weights, registered at tan^2 th = w1/w2: ' // &
      'least contrast of the first subset ', least, '; total off flat by ', flat
    call check(least > 1.0_dp - 1.0e-12_dp .and. flat < 1.0e-14_dp, &
      'E4 a later registration at the right angle makes a whole fringe at any weights, and the total stays flat')
    call part_e5()
  end subroutine part_e4

  subroutine part_e5()
    ! Complex markers and a complex later registration. 2000 records: random weights, markers m and n with random
    ! complex components, a later direction u with random complex components, and its partner v built by removing
    ! from a second random complex vector its projection on u (Gram-Schmidt, not the partner formula of the kernel).
    ! The two subset counts, each the squared size of sqrt(w1) <u,m> + e^{i phi} sqrt(w2) <u,n>, summed, against the
    ! unsorted count, the squared length of sqrt(w1) m + e^{i phi} sqrt(w2) n. The rival is a second direction that is
    ! not perpendicular to u: its sum moves. RISK: an independent stream of the generator, saved and restored, so that
    ! every figure printed after this check is the figure printed before it was added.
    integer :: i, k
    integer(8) :: keep
    real(dp) :: w1, w2, phi, s1, s2, sr, tot, worst, rival
    complex(dp) :: m(2), n(2), u(2), v(2), r(2), ph
    keep = seed; seed = 20261129_8; worst = 0.0_dp; rival = 0.0_dp
    do i = 1, 2000
      w1 = rnd(); w2 = 1.0_dp - w1
      m = [crnd(), crnd()]; m = m / sqrt(sum(abs(m) ** 2))
      n = [crnd(), crnd()]; n = n / sqrt(sum(abs(n) ** 2))
      u = [crnd(), crnd()]; u = u / sqrt(sum(abs(u) ** 2))
      r = [crnd(), crnd()]; v = r - dot_product(u, r) * u; v = v / sqrt(sum(abs(v) ** 2))
      r = r / sqrt(sum(abs(r) ** 2))
      do k = 0, 36
        phi = 2.0_dp * pi * real(k, dp) / 36.0_dp; ph = exp(cmplx(0.0_dp, phi, dp))
        s1 = abs(sqrt(w1) * dot_product(u, m) + ph * sqrt(w2) * dot_product(u, n)) ** 2
        s2 = abs(sqrt(w1) * dot_product(v, m) + ph * sqrt(w2) * dot_product(v, n)) ** 2
        sr = abs(sqrt(w1) * dot_product(r, m) + ph * sqrt(w2) * dot_product(r, n)) ** 2
        tot = sum(abs(sqrt(w1) * m + ph * sqrt(w2) * n) ** 2)
        worst = max(worst, abs(s1 + s2 - tot)); rival = max(rival, abs(s1 + sr - tot))
      end do
    end do
    seed = keep
    write (*, '(a, es9.2, a, f8.5)') '  2000 complex records, complex later registrations: largest |sorted sum - ' // &
      'unsorted| ', worst, '; rival, a direction not perpendicular, off by ', rival
    call check(worst < 1.0e-14_dp .and. rival > 0.1_dp, &
      'E5 a later registration along complex directions sorts complex markers and moves no total')
  end subroutine part_e5

  subroutine part_f()
    real(dp) :: e0(4), e1(4), f0(4), f1(4), psi(4), out(4), ov0, ov1, uu(4, 4)
    integer :: i, j
    ! basis |path, marker>: 1 = |0,r>, 2 = |0,r'>, 3 = |1,r>, 4 = |1,r'>; the law copies the path into the marker
    uu = 0.0_dp; uu(1, 1) = 1.0_dp; uu(2, 2) = 1.0_dp; uu(4, 3) = 1.0_dp; uu(3, 4) = 1.0_dp
    e0 = [1.0_dp, 0.0_dp, 0.0_dp, 0.0_dp]; e1 = [0.0_dp, 0.0_dp, 1.0_dp, 0.0_dp]
    f0 = matmul(uu, e0); f1 = matmul(uu, e1)
    psi = (e0 + e1) / sqrt(2.0_dp); out = matmul(uu, psi)
    ov0 = dot_product(f0, out) ** 2; ov1 = dot_product(f1, out) ** 2
    write (*, '(a, f8.5, a, f8.5, a, es9.2)') '  the law on the sum of the paths: squared overlap with record one ', ov0, &
      ', with record two ', ov1, '; reversible, |U^T U - 1| ', &
      maxval(abs(matmul(transpose(uu), uu) - reshape([((merge(1.0_dp, 0.0_dp, i == j), i = 1, 4), j = 1, 4)], [4, 4])))
    call check(abs(ov0 - 0.5_dp) < 1.0e-15_dp .and. abs(ov1 - 0.5_dp) < 1.0e-15_dp, &
      'F1 the law writes both records at once and yields neither outcome alone')
    write (*, '(a, f8.5, a, f8.5)') '  after the record, the two outcomes keep the frequencies ', &
      out(1) ** 2 + out(2) ** 2, ' and ', out(3) ** 2 + out(4) ** 2
    call check(abs(out(1) ** 2 + out(2) ** 2 - 0.5_dp) < 1.0e-15_dp .and. abs(out(3) ** 2 + out(4) ** 2 - 0.5_dp) &
      < 1.0e-15_dp, 'F2 decoherence chooses no outcome: both remain at their own frequency')
  end subroutine part_f

  subroutine part_g()
    integer :: j, k, m
    real(dp) :: p(20), inten(20), tr, p1, p2, p12, alpha, amin, s, pb1, pb2
    ! n quanta enter one port of a beam splitter of transmission t^2 = 1/2: the creation operator becomes
    ! t a1+ + r a2+, so the state is (t a1+ + r a2+)^n |0> / sqrt(n!); expanded binomially, the amplitude of
    ! k quanta at detector one and n - k at detector two is C(n, k) t^k r^(n-k) sqrt(k! (n-k)!) / sqrt(n!).
    ! Both detectors fire with probability one less the two ways all quanta go one way.
    pb1 = both_fire(1); pb2 = both_fire(2)
    write (*, '(a, es9.2, a, f8.5)') '  one quantum at a beam splitter: both detectors fire with probability ', pb1, &
      '; two quanta (the rival): ', pb2
    amin = 1.0e30_dp
    do j = 1, 1000
      m = 2 + int(18.0_dp * rnd()); s = 0.0_dp
      do k = 1, m
        p(k) = rnd(); inten(k) = 5.0_dp * rnd() ** 3; s = s + p(k)
      end do
      p(1:m) = p(1:m) / s; tr = rnd()
      p1 = tr * sum(p(1:m) * inten(1:m)); p2 = (1.0_dp - tr) * sum(p(1:m) * inten(1:m))
      p12 = tr * (1.0_dp - tr) * sum(p(1:m) * inten(1:m) ** 2)
      alpha = p12 / (p1 * p2); amin = min(amin, alpha)
    end do
    write (*, '(a, f10.6)') '  1000 classical waves of random intensity: least anticorrelation parameter ', amin
    call check(pb1 < 1.0e-15_dp .and. abs(pb2 - 0.5_dp) < 1.0e-12_dp .and. amin >= 1.0_dp - 1.0e-12_dp, &
      'G1 one quantum registers once; every classical wave fires both detectors at least as often as chance')
    call part_g2()
  end subroutine part_g

  subroutine part_g2()
    ! Thermal light: intensity of exponential distribution, density exp(-I) on [0, infinity), no bound. Its mean and mean
    ! square by Simpson's rule on [0, 80] with 800000 intervals (the tail beyond 80 weighs below 1e-30); the parameter
    ! alpha = <I^2>/<I>^2 against two, its value, and against one, the least a classical wave allows. The rival is one
    ! quantum, whose joint firing is zero.
    integer :: k, nq
    real(dp) :: h, x, wq, m0, m1, m2, alpha
    nq = 800000; h = 80.0_dp / real(nq, dp); m0 = 0.0_dp; m1 = 0.0_dp; m2 = 0.0_dp
    do k = 0, nq
      x = h * real(k, dp)
      if (k == 0 .or. k == nq) then
        wq = 1.0_dp
      else if (mod(k, 2) == 1) then
        wq = 4.0_dp
      else
        wq = 2.0_dp
      end if
      m0 = m0 + wq * exp(-x); m1 = m1 + wq * x * exp(-x); m2 = m2 + wq * x * x * exp(-x)
    end do
    m0 = m0 * h / 3.0_dp; m1 = m1 * h / 3.0_dp; m2 = m2 * h / 3.0_dp; alpha = m2 / m1 ** 2
    write (*, '(a, f12.9, a, f12.9, a, es9.2)') '  thermal light, intensity unbounded: total weight ', m0, &
      '; anticorrelation parameter ', alpha, '; one quantum (the rival) ', both_fire(1)
    call check(abs(m0 - 1.0_dp) < 1.0e-12_dp .and. abs(alpha - 2.0_dp) < 1.0e-9_dp .and. alpha >= 1.0_dp .and. &
      both_fire(1) < 1.0e-15_dp, 'G2 a classical wave of unbounded intensity fires both detectors, twice as often as chance')
  end subroutine part_g2

  real(dp) function both_fire(n)
    ! The probability that both detectors fire when n quanta enter, from the binomial expansion of the state.
    integer, intent(in) :: n
    integer :: k
    real(dp) :: t, r, amp, total, ends
    t = sqrt(0.5_dp); r = sqrt(0.5_dp); total = 0.0_dp; ends = 0.0_dp
    do k = 0, n
      amp = binom(n, k) * t ** k * r ** (n - k) * sqrt(fact(k) * fact(n - k) / fact(n))
      total = total + amp ** 2
      if (k == 0 .or. k == n) ends = ends + amp ** 2
    end do
    both_fire = abs(total - ends)
  end function both_fire

  real(dp) function fact(k)
    integer, intent(in) :: k
    integer :: j
    fact = 1.0_dp
    do j = 2, k
      fact = fact * real(j, dp)
    end do
  end function fact

  real(dp) function binom(n, k)
    integer, intent(in) :: n, k
    binom = fact(n) / (fact(k) * fact(n - k))
  end function binom

  subroutine part_h()
    integer :: a, ap, b, bp, i, n, nmid
    real(dp) :: s, smax, x, xp, y, yp, best, w1, x1, x2, xr, mean, dmin
    smax = 0.0_dp
    do a = -1, 1, 2
      do ap = -1, 1, 2
        do b = -1, 1, 2
          do bp = -1, 1, 2
            s = real(a * b + a * bp + ap * b - ap * bp, dp); smax = max(smax, abs(s))
          end do
        end do
      end do
    end do
    best = -1.0e30_dp
    do i = 1, 1000000
      x = 2.0_dp * pi * rnd(); xp = 2.0_dp * pi * rnd(); y = 2.0_dp * pi * rnd(); yp = 2.0_dp * pi * rnd()
      best = max(best, cos(x - y) + cos(x - yp) + cos(xp - y) - cos(xp - yp))
    end do
    s = cos(0.0_dp - pi / 4.0_dp) + cos(0.0_dp + pi / 4.0_dp) + cos(pi / 2.0_dp - pi / 4.0_dp) - &
      cos(pi / 2.0_dp + pi / 4.0_dp)
    write (*, '(a, f4.1, a, f12.9, a, f12.9)') '  local tables: largest |S| ', smax, &
      '; the entangled pair at the stated settings ', s, '; best of 1000000 random settings ', best
    call check(abs(smax - 2.0_dp) < 1.0e-15_dp .and. abs(s - 2.0_dp * sqrt(2.0_dp)) < 1.0e-14_dp .and. &
      best <= 2.0_dp * sqrt(2.0_dp) + 1.0e-12_dp .and. best > 2.82_dp, &
      'H1 local tables stop at 2; the pair reaches 2 sqrt 2 and no setting passes it')
    w1 = 0.5_dp; x1 = -1.0_dp; x2 = 1.0_dp; mean = w1 * x1 + (1.0_dp - w1) * x2; n = 100000; nmid = 0; dmin = 1.0e30_dp
    do i = 1, n
      if (rnd() < w1) then
        xr = x1
      else
        xr = x2
      end if
      dmin = min(dmin, abs(xr - mean))
      if (abs(xr - mean) < 0.5_dp) nmid = nmid + 1
    end do
    write (*, '(a, f5.2, a, i0, a, i0, a, f5.2)') '  a mass superposed at -1 and +1: the average source sits at ', mean, &
      '; registrations within 0.5 of it: ', nmid, ' of ', n, '; nearest ', dmin
    call check(nmid == 0 .and. dmin > 0.99_dp, &
      'H2 a gravity sourced by the average puts the mass where no registration finds it')
    call part_h3()
  end subroutine part_h

  subroutine part_h3()
    ! Tsirelson for every state. 200000 random states of two systems of two outcomes each, with complex amplitudes,
    ! each registered on the near side along two random directions of the sphere of complex directions and on the far
    ! side along two more: each registration is the matrix n . sigma, scored plus and minus one; the four correlations
    ! are the real expectations of the joint registrations, computed from the four amplitudes; their four-setting sum
    ! S = E(a,b) + E(a,b') + E(a',b) - E(a',b'), the last with its sign reversed, against 2 sqrt 2,
    ! and against 2, the local bound, which entangled states pass. Then 100000 random quadruples of unit vectors in six
    ! real dimensions against the same bound. RISK: an independent stream of the generator, saved and restored.
    integer :: i, j
    integer(8) :: keep
    real(dp) :: big, bigv, sv, uv(6, 4), nv(3)
    complex(dp) :: psi(0:3), op(2, 2, 4), e(4)
    keep = seed; seed = 20261130_8; big = -1.0e30_dp; bigv = -1.0e30_dp
    do i = 1, 200000
      psi = [crnd(), crnd(), crnd(), crnd()]; psi = psi / sqrt(sum(abs(psi) ** 2))
      do j = 1, 4
        nv = [2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp, 2.0_dp * rnd() - 1.0_dp]
        nv = nv / sqrt(sum(nv ** 2))
        op(:, :, j) = reshape([cmplx(nv(3), 0.0_dp, dp), cmplx(nv(1), nv(2), dp), &
          cmplx(nv(1), -nv(2), dp), cmplx(-nv(3), 0.0_dp, dp)], [2, 2])
      end do
      e(1) = corr2(psi, op(:, :, 1), op(:, :, 3)); e(2) = corr2(psi, op(:, :, 1), op(:, :, 4))
      e(3) = corr2(psi, op(:, :, 2), op(:, :, 3)); e(4) = corr2(psi, op(:, :, 2), op(:, :, 4))
      big = max(big, real(e(1) + e(2) + e(3) - e(4), dp))
    end do
    do i = 1, 100000
      do j = 1, 4
        call random_unit6(uv(:, j))
      end do
      sv = dot_product(uv(:, 1), uv(:, 3)) + dot_product(uv(:, 1), uv(:, 4)) + dot_product(uv(:, 2), uv(:, 3)) &
        - dot_product(uv(:, 2), uv(:, 4))
      bigv = max(bigv, sv)
    end do
    seed = keep
    write (*, '(a, f12.9, a, f12.9)') '  200000 random complex states at random complex registrations: largest S ', &
      big, '; 100000 quadruples of unit vectors in six dimensions: largest S ', bigv
    call check(big <= 2.0_dp * sqrt(2.0_dp) + 1.0e-12_dp .and. big > 2.0_dp .and. &
      bigv <= 2.0_dp * sqrt(2.0_dp) + 1.0e-12_dp, &
      'H3 no state, at any registrations, passes 2 sqrt 2, and entangled states pass the local bound')
  end subroutine part_h3
  subroutine part_i()
    ! I1. A laboratory of two systems of two outcomes, the friend's record written: amplitude c0 on |00> and c1 on |11>,
    ! each carried by a reservoir copy r0 or r1 in four complex dimensions. 2000 random cases: random c, random reservoir
    ! copies made perpendicular by Gram-Schmidt, a random Hermitian registration W on the laboratory alone. The mean of
    ! W against the mixture |c0|^2 W(00,00) + |c1|^2 W(11,11). The rival: copies that overlap, r1 replaced by
    ! 0.6 r0 + 0.8 r1, as a record that can still be turned back.
    ! I2. The four-setting sum S = E(a,b) + E(a,b') + E(a',b) - E(a',b'), each registration cos(t) Z + sin(t) X, scanned
    ! over 32 angles a side, for the pair registered (the mixture of |00> and |11>) and the pair unregistered (the state
    ! (|00> + |11>)/sqrt 2), each correlation the trace of the state against the joint registration, built as matrices.
    ! RISK: an independent stream of the generator, saved and restored.
    integer :: k, l, lp, e, i1, i2, i3, i4
    integer(8) :: keep
    real(dp) :: worst, rival, sreg, sbell, t(0:31), ev(4), evb(4)
    complex(dp) :: c(0:1), r0(4), r1(4), q(4), w(0:3, 0:3), a(0:3, 0:3), psi(0:3, 4), psr(0:3, 4), mn, mr, mix
    real(dp) :: zx(2, 2, 0:31), rho(4, 4), bell(4, 4)
    keep = seed; seed = 20261201_8; worst = 0.0_dp; rival = 0.0_dp
    do k = 1, 2000
      c = [crnd(), crnd()]; c = c / sqrt(sum(abs(c) ** 2))
      r0 = [crnd(), crnd(), crnd(), crnd()]; r0 = r0 / sqrt(sum(abs(r0) ** 2))
      q = [crnd(), crnd(), crnd(), crnd()]; r1 = q - dot_product(r0, q) * r0; r1 = r1 / sqrt(sum(abs(r1) ** 2))
      do l = 0, 3
        do lp = 0, 3
          a(l, lp) = crnd()
        end do
      end do
      w = a + transpose(conjg(a))
      psi = (0.0_dp, 0.0_dp); psr = (0.0_dp, 0.0_dp)
      psi(0, :) = c(0) * r0; psi(3, :) = c(1) * r1
      psr(0, :) = c(0) * r0; psr(3, :) = c(1) * (0.6_dp * r0 + 0.8_dp * r1)
      mn = (0.0_dp, 0.0_dp); mr = (0.0_dp, 0.0_dp)
      do e = 1, 4
        do l = 0, 3
          do lp = 0, 3
            mn = mn + conjg(psi(l, e)) * w(l, lp) * psi(lp, e)
            mr = mr + conjg(psr(l, e)) * w(l, lp) * psr(lp, e)
          end do
        end do
      end do
      mix = abs(c(0)) ** 2 * w(0, 0) + abs(c(1)) ** 2 * w(3, 3)
      worst = max(worst, abs(mn - mix)); rival = max(rival, abs(mr - mix))
    end do
    seed = keep
    write (*, '(a, es9.2, a, f8.5)') '  2000 registered laboratories: largest |mean - mixture| ', worst, &
      '; rival, copies that overlap, off by ', rival
    call check(worst < 1.0e-13_dp .and. rival > 0.1_dp, &
      'I1 a registered record hides every cross term from registrations on the laboratory alone')
    do k = 0, 31
      t(k) = pi * real(k, dp) / 16.0_dp
      zx(:, :, k) = reshape([cos(t(k)), sin(t(k)), sin(t(k)), -cos(t(k))], [2, 2])
    end do
    rho = 0.0_dp; rho(1, 1) = 0.5_dp; rho(4, 4) = 0.5_dp
    bell = 0.0_dp; bell(1, 1) = 0.5_dp; bell(1, 4) = 0.5_dp; bell(4, 1) = 0.5_dp; bell(4, 4) = 0.5_dp
    sreg = -1.0e30_dp; sbell = -1.0e30_dp
    do i1 = 0, 31
      do i2 = 0, 31
        do i3 = 0, 31
          do i4 = 0, 31
            ev(1) = corr4(rho, zx(:, :, i1), zx(:, :, i3)); ev(2) = corr4(rho, zx(:, :, i1), zx(:, :, i4))
            ev(3) = corr4(rho, zx(:, :, i2), zx(:, :, i3)); ev(4) = corr4(rho, zx(:, :, i2), zx(:, :, i4))
            evb(1) = corr4(bell, zx(:, :, i1), zx(:, :, i3)); evb(2) = corr4(bell, zx(:, :, i1), zx(:, :, i4))
            evb(3) = corr4(bell, zx(:, :, i2), zx(:, :, i3)); evb(4) = corr4(bell, zx(:, :, i2), zx(:, :, i4))
            sreg = max(sreg, ev(1) + ev(2) + ev(3) - ev(4)); sbell = max(sbell, evb(1) + evb(2) + evb(3) - evb(4))
          end do
        end do
      end do
    end do
    write (*, '(a, f12.9, a, f12.9)') '  pair registered: largest S ', sreg, '; pair unregistered: largest S ', sbell
    call check(sreg <= 2.0_dp + 1.0e-12_dp .and. abs(sbell - 2.0_dp * sqrt(2.0_dp)) < 1.0e-12_dp, &
      'I2 registered outcomes keep the four-setting sum within two; the unregistered pair reaches 2 sqrt 2')
  end subroutine part_i

  real(dp) function corr4(rho, a, b)
    ! The trace of a two-system state rho (indices 2 i + j + 1) against the joint registration a (x) b.
    real(dp), intent(in) :: rho(4, 4), a(2, 2), b(2, 2)
    integer :: i, j, k, l
    corr4 = 0.0_dp
    do i = 0, 1
      do j = 0, 1
        do k = 0, 1
          do l = 0, 1
            corr4 = corr4 + rho(2 * k + l + 1, 2 * i + j + 1) * a(i + 1, k + 1) * b(j + 1, l + 1)
          end do
        end do
      end do
    end do
  end function corr4

  subroutine part_j()
    ! Two masses of m = 1e-14 kg. Mass one's branches at -h and +h, mass two's centre at d, its branches at d - h and
    ! d + h; d = 450 micrometres, split 2h = 250 micrometres, tau = 2.5 s, K = G m^2 tau / hbar. Each phase is the
    ! Newtonian phase K / r of two point masses (outside two uniform spheres the field is that of points).
    ! J1. Mass one's interferometer phase from mass two, mass two split at equal weights:
    !   source rule: mass two's source at its centre d, the forces that split it read by nothing;
    !   mean field: mass two's source spread over d - h and d + h with weights w and 1 - w;
    !   quantized gravity: the four branch-pair phases K / |x2 - x1| applied to the product state, mass one's reduced
    !     coherence read for its phase and its visibility, and the concurrence of the pair;
    !   conditional gravity: an isolated superposed mass sources nothing, phase zero;
    !   and, with mass two held unsplit at d, its place registered, the phase every model gives a registered mass:
    !   the change each model predicts when mass two is split, each computed as its split phase less that phase.
    ! J2. Penrose and Diosi: E = G m^2 (6/(5R) - 1/(2h)) for spheres of radius R = 1 micrometre, rate E / hbar, and
    !   the visibility exp(-rate tau) left to mass one; beside it the radius of a diamond sphere of this mass,
    !   density 3500 kg/m^3, and its rate.
    ! J3. Momentum under the source rule: each of the four runs, the masses registered on their branches, the impulse
    !   each mass took from the other's source over tau, from positions; the largest imbalance of a run, the average
    !   at equal weights, and at the weights 0.3 and 0.6 of the near branches; the accepted law balances every run.
    !   Beside them the pull G m^2 / h^2 a branch takes from its own body's source at the centre, from positions,
    !   and a run's imbalance as an average force over tau.
    ! J4. The common force: 1000 random Hermitian forces on two unregistered directions and random pairs of
    !   perpendicular complex directions, the second built by Gram-Schmidt from a random vector; the average of the
    !   force along the pair against half its trace; the force f, -f of a Stern and Gerlach magnet; the rival, the
    !   force read along the state, which reads its weights. RISK: an independent stream, saved and restored.
    ! J5. The registration switch: mass two split at equal weights and registered on its branch after the fraction s
    !   of the run, s = 0, 1/2, 1 (s = 1: never). Each model's phases built from positions over the two stretches of
    !   the run, mass one's coherence summed over the two registered outcomes as complex numbers; quantized gravity
    !   from the four-branch state with mass two's cross terms removed at the registration. Beside it the energy of
    !   the two sources, -G m^2 / r from their places, before a registration of mass two and after it at each branch,
    !   and k T ln 2 at 300 K, the least heat of the registration that moves it.
    ! J6. The separation in proportion: (mean field - source rule) / source rule at splits 250, 90 and 9 micrometres,
    !   each phase from positions, and the ratio times (d/h)^2 at the smallest split.
    ! Every distance is computed from positions; no formula of the kernel is entered.
    real(dp), parameter :: g = 6.67430e-11_dp, hbar = 1.054571817e-34_dp, m = 1.0e-14_dp, tau = 2.5_dp
    real(dp), parameter :: d = 450.0e-6_dp, h = 125.0e-6_dp, rs = 1.0e-6_dp, pi = acos(-1.0_dp)
    real(dp) :: kk, x1(2), x2(2), src, mf, mfa, mfb, slope, unsplit, qgph, qgvis, conc, ephi(2, 2), rate, vispd, w
    real(dp) :: cgsplit, rdia, ratedia, imp(2, 2), worstimp, avgeq, avgun, pw(2), qw(2), fdev, fsg, frival, f0
    real(dp) :: tr, fself, sw(3), srph(3), srvis(3), qgsw(3), mfsw(3), cgsw(3), ph1, ph2, hs(3), rat(3), s0
    complex(dp) :: csr, cqg, cmf, ccg
    real(dp) :: eb, el, er, eav
    integer :: l
    complex(dp) :: psi(2, 2), coh, fm(2, 2), u(2), v(2), qv(2), s(2)
    integer :: i, j, k
    integer(8) :: keep
    kk = g * m ** 2 * tau / hbar
    x1 = [-h, h]; x2 = [d - h, d + h]
    src = kk / abs(d - x1(2)) - kk / abs(d - x1(1))
    w = 0.5_dp
    mf = w * (kk / abs(x2(1) - x1(2)) - kk / abs(x2(1) - x1(1))) &
      + (1.0_dp - w) * (kk / abs(x2(2) - x1(2)) - kk / abs(x2(2) - x1(1)))
    mfa = kk / abs(x2(1) - x1(2)) - kk / abs(x2(1) - x1(1))
    mfb = kk / abs(x2(2) - x1(2)) - kk / abs(x2(2) - x1(1))
    slope = mfa - mfb
    do i = 1, 2
      do j = 1, 2
        ephi(i, j) = kk / abs(x2(j) - x1(i))
        psi(i, j) = 0.5_dp * exp(cmplx(0.0_dp, ephi(i, j), dp))
      end do
    end do
    coh = 2.0_dp * (psi(2, 1) * conjg(psi(1, 1)) + psi(2, 2) * conjg(psi(1, 2)))
    qgph = atan2(aimag(coh), real(coh, dp)); qgvis = abs(coh)
    conc = 2.0_dp * abs(psi(1, 1) * psi(2, 2) - psi(1, 2) * psi(2, 1))
    unsplit = kk / abs(d - x1(2)) - kk / abs(d - x1(1))
    cgsplit = 0.0_dp
    write (*, '(a, f10.6, a, f10.6, a, f10.6, a, f10.6)') '  phase from mass two: source rule ', src, '; mean field ', &
      mf, '; quantized ', qgph, '; conditional gravity ', 0.0_dp
    write (*, '(a, f10.6, a, f10.6, a, f8.5)') '  quantized: visibility of mass one ', qgvis, '; concurrence ', conc, &
      '; mean field per unit weight ', slope
    write (*, '(a, f10.6, a, f10.6, a, f10.6)') '  phase change when mass two splits: source rule ', src - unsplit, &
      '; mean field ', mf - unsplit, '; conditional gravity ', cgsplit - unsplit
    call check(src > 0.0_dp .and. src < mf .and. abs(mf - qgph) < 1.0e-12_dp .and. conc > 0.1_dp .and. &
      abs(src - unsplit) < 1.0e-15_dp .and. abs(slope) > 0.1_dp .and. qgvis < 1.0_dp .and. &
      abs(cgsplit - unsplit + src) < 1.0e-15_dp, &
      'J1 the source rule gives a phase no rival gives: above zero, below the mean field, blind to the weights')
    rate = g * m ** 2 * (6.0_dp / (5.0_dp * rs) - 1.0_dp / (2.0_dp * h)) / hbar
    vispd = exp(-rate * tau)
    write (*, '(a, f10.4, a, es10.3)') '  Penrose and Diosi: rate per second ', rate, '; visibility left after tau ', &
      vispd
    rdia = (3.0_dp * m / (4.0_dp * pi * 3500.0_dp)) ** (1.0_dp / 3.0_dp)
    ratedia = g * m ** 2 * (6.0_dp / (5.0_dp * rdia) - 1.0_dp / (2.0_dp * h)) / hbar
    write (*, '(a, f8.4, a, f10.4, a, es10.3)') '  diamond sphere of this mass: radius (micrometres) ', rdia * 1.0e6_dp, &
      '; rate per second ', ratedia, '; visibility left ', exp(-ratedia * tau)
    call check(rate > 0.0_dp .and. vispd < 1.0e-50_dp .and. exp(-ratedia * tau) < 1.0e-50_dp, &
      'J2 the collapse of Penrose and Diosi takes the fringe that the source rule leaves whole')
    ! J3: mass one at x1(i), mass two at x2(j); mass one's source at 0, mass two's at d; impulse on one toward two,
    ! tau G m^2 / (d - x1)^2, less the impulse on two toward one, tau G m^2 / x2^2.
    worstimp = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        imp(i, j) = tau * g * m ** 2 / (d - x1(i)) ** 2 - tau * g * m ** 2 / (x2(j) - 0.0_dp) ** 2
        worstimp = max(worstimp, abs(imp(i, j)))
      end do
    end do
    pw = [0.5_dp, 0.5_dp]; qw = [0.5_dp, 0.5_dp]
    avgeq = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        avgeq = avgeq + pw(i) * qw(j) * imp(i, j)
      end do
    end do
    pw = [0.3_dp, 0.7_dp]; qw = [0.6_dp, 0.4_dp]
    avgun = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        avgun = avgun + pw(i) * qw(j) * imp(i, j)
      end do
    end do
    write (*, '(a, es10.3, a, es10.3, a, es10.3, a, es10.3)') '  momentum (kg m/s): largest imbalance of a run ', &
      worstimp, '; average at equal weights ', avgeq, '; at weights 0.3 and 0.6 ', avgun, '; hbar/(2h) ', hbar / (2.0_dp * h)
    fself = g * m ** 2 / abs(x1(2) - 0.0_dp) ** 2
    write (*, '(a, es10.3, a, es10.3)') '  self-pull of a branch from its own source (N) ', fself, &
      '; a run''s imbalance as an average force (N) ', worstimp / tau
    call check(worstimp > 1.0e-32_dp .and. abs(avgeq) < 1.0e-45_dp .and. abs(avgun) > 1.0e-33_dp .and. &
      abs(imp(1, 2)) < 1.0e-45_dp .and. abs(imp(2, 1)) < 1.0e-45_dp, &
      'J3 the sources balance; a run need not, and the runs balance on their average at equal weights only')
    ! J4
    keep = seed; seed = 20261202_8; fdev = 0.0_dp; fsg = 0.0_dp; frival = 0.0_dp
    do k = 1, 1000
      fm(1, 1) = cmplx(2.0_dp * rnd() - 1.0_dp, 0.0_dp, dp); fm(2, 2) = cmplx(2.0_dp * rnd() - 1.0_dp, 0.0_dp, dp)
      fm(1, 2) = crnd(); fm(2, 1) = conjg(fm(1, 2))
      u = [crnd(), crnd()]; u = u / sqrt(sum(abs(u) ** 2))
      qv = [crnd(), crnd()]; v = qv - dot_product(u, qv) * u; v = v / sqrt(sum(abs(v) ** 2))
      tr = real(fm(1, 1) + fm(2, 2), dp)
      fdev = max(fdev, abs(0.5_dp * real(dot_product(u, matmul(fm, u)) + dot_product(v, matmul(fm, v)), dp) - 0.5_dp * tr))
      f0 = 2.0_dp * rnd() - 1.0_dp
      fsg = max(fsg, abs(0.5_dp * (f0 * (abs(u(1)) ** 2 - abs(u(2)) ** 2) + f0 * (abs(v(1)) ** 2 - abs(v(2)) ** 2))))
      s = [crnd(), crnd()]; s = s / sqrt(sum(abs(s) ** 2))
      frival = max(frival, abs(real(dot_product(s, matmul(fm, s)), dp) - 0.5_dp * tr))
    end do
    seed = keep
    write (*, '(a, es10.3, a, es10.3, a, f8.5)') '  common force over 1000 forces and bases: largest |average - half trace| ', &
      fdev, '; Stern and Gerlach force, largest average ', fsg, '; the force along the state (the rival) off by ', frival
    call check(fdev < 1.0e-14_dp .and. fsg < 1.0e-14_dp .and. frival > 0.1_dp, &
      'J4 the common force is read in no basis and reads no weight; a force that tells the branches apart moves no source')
    ! J5
    sw = [0.0_dp, 0.5_dp, 1.0_dp]
    do l = 1, 3
      s0 = sw(l)
      csr = (0.0_dp, 0.0_dp); cqg = (0.0_dp, 0.0_dp); cmf = (0.0_dp, 0.0_dp); ccg = (0.0_dp, 0.0_dp)
      do j = 1, 2
        ! after the registration mass two's source, mean field and conditional source all sit on branch j
        ph2 = kk / abs(x2(j) - x1(2)) - kk / abs(x2(j) - x1(1))
        ph1 = kk / abs(d - x1(2)) - kk / abs(d - x1(1))
        csr = csr + 0.5_dp * exp(cmplx(0.0_dp, s0 * ph1 + (1.0_dp - s0) * ph2, dp))
        cmf = cmf + 0.5_dp * exp(cmplx(0.0_dp, s0 * mf + (1.0_dp - s0) * ph2, dp))
        ccg = ccg + 0.5_dp * exp(cmplx(0.0_dp, (1.0_dp - s0) * ph2, dp))
        ! quantized: the four branch phases act the whole run; the registration removes the cross terms in j, so
        ! mass one's coherence is the sum over j of psi(2, j) conj(psi(1, j)) of the state of J1
        cqg = cqg + 2.0_dp * psi(2, j) * conjg(psi(1, j))
      end do
      srph(l) = atan2(aimag(csr), real(csr, dp)); srvis(l) = abs(csr)
      qgsw(l) = atan2(aimag(cqg), real(cqg, dp)); mfsw(l) = atan2(aimag(cmf), real(cmf, dp))
      cgsw(l) = atan2(aimag(ccg), real(ccg, dp))
    end do
    write (*, '(a, 3f10.6)') '  registered after s = 0, 1/2, 1: source rule phase ', srph
    write (*, '(a, 3f10.6)') '    source rule visibility ', srvis
    write (*, '(a, 3f10.6, a, 3f10.6, a, 3f10.6)') '    quantized ', qgsw, '; mean field ', mfsw, '; conditional ', cgsw
    eb = -g * m ** 2 / abs(d - 0.0_dp); el = -g * m ** 2 / abs(x2(1) - 0.0_dp) - eb; er = -g * m ** 2 / abs(x2(2) - 0.0_dp) - eb
    eav = 0.5_dp * (el + er)
    write (*, '(a, es10.3, a, es10.3, a, es10.3, a, es10.3)') '    energy of the sources moved by a registration (J): at d - h ', &
      el, '; at d + h ', er, '; average ', eav, '; k T ln 2 at 300 K ', 1.380649e-23_dp * 300.0_dp * log(2.0_dp)
    call check(srph(1) > srph(2) .and. srph(2) > srph(3) .and. abs(srph(1) - mf) < 1.0e-12_dp .and. &
      abs(srph(3) - src) < 1.0e-12_dp .and. abs(qgsw(1) - qgsw(3)) < 1.0e-15_dp .and. abs(qgsw(2) - qgph) < 1.0e-12_dp &
      .and. abs(mfsw(1) - mfsw(3)) < 1.0e-12_dp .and. abs(srvis(1) - qgvis) < 1.0e-12_dp .and. srvis(3) > 1.0_dp - 1.0e-15_dp &
      .and. el < 0.0_dp .and. er > 0.0_dp .and. eav < 0.0_dp, &
      'J5 registering mass two moves mass one under the source rule; quantized gravity and the mean field keep the phase')
    ! J6
    hs = [125.0e-6_dp, 45.0e-6_dp, 4.5e-6_dp]
    do l = 1, 3
      ph1 = kk / abs(d - hs(l)) - kk / abs(d + hs(l))
      ph2 = 0.5_dp * (kk / abs(d - 2.0_dp * hs(l)) - kk / d) + 0.5_dp * (kk / d - kk / abs(d + 2.0_dp * hs(l)))
      rat(l) = (ph2 - ph1) / ph1
    end do
    write (*, '(a, 3f10.5, a, f8.5)') '  separation over the source phase at splits 250, 90, 9 micrometres ', rat, &
      '; times (d/h)^2 at 9 micrometres ', rat(3) * (d / hs(3)) ** 2
    call check(rat(1) > rat(2) .and. rat(2) > rat(3) .and. rat(1) > 0.3_dp .and. rat(3) < 1.0e-3_dp .and. &
      abs(rat(3) * (d / hs(3)) ** 2 - 3.0_dp) < 0.01_dp, &
      'J6 the separation vanishes as 3 (h/d)^2: the test needs a split comparable to the distance')
  end subroutine part_j

  real(dp) function overlap_quad(sig)
    ! The binding of two uniform spheres of unit radius and unit mass whose centres are sig apart, in units of
    ! G m^2 / R: the midpoint rule over the second sphere, in spherical shells about its centre, of the potential of
    ! the first, (3 - r^2)/2 inside and 1/r outside (Gauss). No polynomial of the overlap is entered.
    real(dp), intent(in) :: sig
    integer, parameter :: nr = 600, nc = 600
    integer :: i, j
    real(dp) :: rp, cmu, r, phi, acc
    acc = 0.0_dp
    do i = 1, nr
      rp = (i - 0.5_dp) / nr
      do j = 1, nc
        cmu = -1.0_dp + 2.0_dp * (j - 0.5_dp) / nc
        r = sqrt(max(rp ** 2 + sig ** 2 + 2.0_dp * rp * sig * cmu, 0.0_dp))
        if (r <= 1.0_dp) then
          phi = 0.5_dp * (3.0_dp - r ** 2)
        else
          phi = 1.0_dp / r
        end if
        acc = acc + rp ** 2 * phi
      end do
    end do
    overlap_quad = 1.5_dp * acc * (1.0_dp / nr) * (2.0_dp / nc)
  end function overlap_quad

  real(dp) function bind(gm2, rr, off)
    ! The binding of an arm of radius rr to a source of the same mass and radius whose centre is off from its own.
    real(dp), intent(in) :: gm2, rr, off
    if (off <= 2.0_dp * rr) then
      bind = gm2 / rr * overlap_quad(off / rr)
    else
      bind = gm2 / off
    end if
  end function bind

  subroutine part_k()
    real(dp), parameter :: g = 6.67430e-11_dp, hbar = 1.054571817e-34_dp, m = 1.0e-14_dp, tau = 2.5_dp
    real(dp), parameter :: d = 450.0e-6_dp, h = 125.0e-6_dp, rr = 1.0e-6_dp, dl = 250.0e-6_dp
    real(dp), parameter :: amu = 1.66053906660e-27_dp, kb = 1.380649e-23_dp, c = 299792458.0_dp
    real(dp) :: q(4), sg(4), poly(4), gm2, xl(3), xs, e0, e1, phsr, pdph, mfh, mf3, qgp, x2l(2), x2s, tl1, tl2
    real(dp) :: rdia, phdia, ph101, fpull, drift, mrb, rnrb, erb, mn, rn, en, egrb, egn, lam, re
    real(dp) :: hs(4), imp, bimp, en2, ben, ratm(4), rate(4), kk, x1(2), x2(2), src, reg, dc, dlt, ca, cb, sa, sb
    real(dp) :: imps(2, 2), worst, avgun, pw(2), qw(2)
    complex(dp) :: za, zb
    integer :: l, i, j
    logical :: okb
    ! K1. the overlap energy by quadrature at centres 0, 1, 2 and 3 radii apart
    sg = [0.0_dp, 1.0_dp, 2.0_dp, 3.0_dp]
    do l = 1, 4
      q(l) = overlap_quad(sg(l))
    end do
    poly(1:3) = 6.0_dp / 5.0_dp - sg(1:3) ** 2 / 2.0_dp + 3.0_dp * sg(1:3) ** 3 / 16.0_dp - sg(1:3) ** 5 / 160.0_dp
    poly(4) = 1.0_dp / sg(4)
    write (*, '(a, 4f10.6, a, es9.2)') '  overlap energy by quadrature at 0, 1, 2, 3 radii (G m^2 / R) ', q, &
      '; largest gap to the classical form ', maxval(abs(q - poly))
    call check(maxval(abs(q - poly)) < 1.0e-5_dp .and. q(1) > q(2) .and. q(2) > q(3) .and. q(3) > q(4), &
      'K1 an arm on its own source is bound by 6/5, deepest; at contact the binding meets that of two points')
    ! K2. one mass with a spin of one: levels pulled with +f, 0, -f displace their arms by +dl, 0, -dl; the source
    ! moves with the average, and the arms m = 0 and m = +1 are populated
    gm2 = g * m ** 2
    xl = [dl, 0.0_dp, -dl]; xs = sum(xl) / 3.0_dp
    e0 = bind(gm2, rr, abs(xl(2) - xs)); e1 = bind(gm2, rr, abs(xl(1) - xs))
    phsr = (e0 - e1) * tau / hbar
    pdph = g * m ** 2 * (6.0_dp / (5.0_dp * rr) - 1.0_dp / dl) / hbar * tau
    ! the mean field: the body's own source spread over the two arms with weights w and 1 - w
    mfh = ((0.5_dp * bind(gm2, rr, 0.0_dp) + 0.5_dp * bind(gm2, rr, dl)) &
      - (0.5_dp * bind(gm2, rr, dl) + 0.5_dp * bind(gm2, rr, 0.0_dp))) * tau / hbar
    mf3 = ((0.3_dp * bind(gm2, rr, 0.0_dp) + 0.7_dp * bind(gm2, rr, dl)) &
      - (0.3_dp * bind(gm2, rr, dl) + 0.7_dp * bind(gm2, rr, 0.0_dp))) * tau / hbar
    ! quantized gravity: each branch meets only its own mass, at no offset
    qgp = (bind(gm2, rr, 0.0_dp) - bind(gm2, rr, 0.0_dp)) * tau / hbar
    ! two levels pulled with +f and -f: arms at +dl/2 and -dl/2, the source at their average
    x2l = [0.5_dp * dl, -0.5_dp * dl]; x2s = sum(x2l) / 2.0_dp
    tl1 = (bind(gm2, rr, abs(x2l(1) - x2s)) - bind(gm2, rr, abs(x2l(2) - x2s))) * tau / hbar
    ! two levels pulled with 0 and +f
    x2l = [0.0_dp, dl]; x2s = sum(x2l) / 2.0_dp
    tl2 = (bind(gm2, rr, abs(x2l(1) - x2s)) - bind(gm2, rr, abs(x2l(2) - x2s))) * tau / hbar
    rdia = (3.0_dp * m / (4.0_dp * pi * 3500.0_dp)) ** (1.0_dp / 3.0_dp)
    phdia = (bind(gm2, rdia, 0.0_dp) - bind(gm2, rdia, dl)) * tau / hbar
    ph101 = (bind(gm2, 1.01_dp * rr, 0.0_dp) - bind(gm2, 1.01_dp * rr, dl)) * tau / hbar
    fpull = gm2 / dl ** 2; drift = 0.5_dp * fpull / m * tau ** 2
    write (*, '(a, f10.3, a, f10.3, a, f10.3)') '  one mass, arms m = 0 and m = +1: source rule phase ', phsr, &
      '; Penrose and Diosi energy times tau / hbar ', pdph, '; diamond radius ', phdia
    write (*, '(a, es9.2, a, f9.4, a, es9.2, a, es9.2, a, es9.2)') '    mean field at equal weights ', mfh, &
      '; at weights 0.3 and 0.7 ', mf3, '; quantized ', qgp, '; two levels +f, -f ', tl1, '; two levels 0, +f ', tl2
    write (*, '(a, f8.4, a, es10.3, a, es10.3)') '    radius 1 per cent larger: phase moves by ', ph101 - phsr, &
      '; pull of the source on the far arm (N) ', fpull, '; its displacement over tau (m) ', drift
    call check(abs(phsr - pdph) < 1.0e-5_dp * pdph .and. phsr > 100.0_dp .and. abs(mfh) < 1.0e-12_dp .and. &
      abs(mf3) < phsr .and. abs(mf3) > 1.0_dp .and. abs(qgp) < 1.0e-12_dp .and. abs(tl1) < 1.0e-12_dp .and. &
      abs(tl2) < 1.0e-12_dp .and. phdia > phsr, &
      'K2 one mass with an arm on its source takes the collapse energy as a phase; no rival turns it, two levels do not')
    ! K3. the largest one-mass phase of an atom and of a neutron: one arm on its source, the other far, the mass in a
    ! nucleus of radius 1.2 fm A^(1/3); against the Earth's pull across one centimetre, m g (0.01 m)
    mrb = 86.909180527_dp * amu; rnrb = 1.2e-15_dp * 87.0_dp ** (1.0_dp / 3.0_dp)
    erb = bind(g * mrb ** 2, rnrb, 0.0_dp); egrb = mrb * 9.80665_dp * 0.01_dp
    mn = 1.67492749804e-27_dp; rn = 0.84e-15_dp
    en = bind(g * mn ** 2, rn, 0.0_dp); egn = mn * 9.80665_dp * 0.01_dp
    write (*, '(a, es10.3, a, es9.2, a, es10.3, a, es9.2)') '  rubidium 87: largest one-mass rate (rad/s) ', erb / hbar, &
      '; share of m g (1 cm) ', erb / egrb, '; neutron ', en / hbar, '; share ', en / egn
    call check(erb / egrb < 1.0e-18_dp .and. en / egn < 1.0e-18_dp .and. erb / hbar < 1.0e-11_dp, &
      'K3 no atom or neutron interferometer reaches the rule: its largest one-mass phase is below 1e-11 rad per second')
    ! K4. the costs at four splits, from positions, against the kernel's bounds, and the bounds at ordinary matter
    hs = [125.0e-6_dp, 45.0e-6_dp, 4.5e-6_dp, 0.45e-6_dp]
    okb = .true.
    do l = 1, 4
      imp = tau * gm2 / (d - hs(l)) ** 2 - tau * gm2 / (d + hs(l)) ** 2
      bimp = 64.0_dp * tau * gm2 * hs(l) / (9.0_dp * d ** 3)
      en2 = -gm2 / d - 0.5_dp * (-gm2 / (d - hs(l)) - gm2 / (d + hs(l)))
      ben = 4.0_dp * gm2 * hs(l) ** 2 / (3.0_dp * d ** 3)
      okb = okb .and. imp <= bimp .and. abs(en2) <= ben
      ratm(l) = (imp / (tau * gm2 / d ** 2)) / (hs(l) / d)
      rate(l) = (abs(en2) / (gm2 / d)) / (hs(l) / d) ** 2
    end do
    ! the drift of unmatched weights against the worst run, from the four runs of J3
    x1 = [-h, h]; x2 = [d - h, d + h]; worst = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        imps(i, j) = tau * gm2 / (d - x1(i)) ** 2 - tau * gm2 / x2(j) ** 2
        worst = max(worst, abs(imps(i, j)))
      end do
    end do
    pw = [0.3_dp, 0.7_dp]; qw = [0.6_dp, 0.4_dp]; avgun = 0.0_dp
    do i = 1, 2
      do j = 1, 2
        avgun = avgun + pw(i) * qw(j) * imps(i, j)
      end do
    end do
    lam = hbar / sqrt(1.0_dp * kb * 300.0_dp); re = 6.371e6_dp
    write (*, '(a, 4f8.4, a, 4f8.4)') '  imbalance share over h/d at splits 250, 90, 9, 0.9 micrometres ', ratm, &
      '; energy share over (h/d)^2 ', rate
    write (*, '(a, es10.3, a, es10.3, a, es10.3, a, es10.3)') '    coherence length of 1 kg at 300 K (m) ', lam, &
      '; bound on a run''s share at the Earth''s radius ', 64.0_dp * lam / (9.0_dp * re), '; on the energy share ', &
      4.0_dp * lam ** 2 / (3.0_dp * re ** 2), '; drift of weights 0.3, 0.6 over the worst run ', abs(avgun) / worst
    write (*, '(a, es10.3)') '    bound on the energy a registration moves, two kilograms one metre apart (J) ', &
      4.0_dp * g * 1.0_dp ** 2 * lam ** 2 / (3.0_dp * 1.0_dp ** 3)
    call check(okb .and. abs(ratm(4) - 4.0_dp) < 0.01_dp .and. abs(rate(4) - 1.0_dp) < 0.01_dp .and. &
      abs(avgun) <= worst, &
      'K4 the costs fall as h and h^2 below the kernel''s bounds; unmatched weights drift less than one run')
    ! K5. the delay of the switch: mass two registered at half the run, and a light time later
    kk = g * m ** 2 * tau / hbar
    src = kk / abs(d - x1(2)) - kk / abs(d - x1(1))
    reg = 0.5_dp * ((kk / abs(x2(1) - x1(2)) - kk / abs(x2(1) - x1(1))) + (kk / abs(x2(2) - x1(2)) - kk / abs(x2(2) - x1(1))))
    dc = d / c; dlt = dc / tau
    za = (0.0_dp, 0.0_dp); zb = (0.0_dp, 0.0_dp)
    do j = 1, 2
      ca = kk / abs(x2(j) - x1(2)) - kk / abs(x2(j) - x1(1))
      za = za + 0.5_dp * exp(cmplx(0.0_dp, 0.5_dp * src + 0.5_dp * ca, dp))
      zb = zb + 0.5_dp * exp(cmplx(0.0_dp, (0.5_dp + dlt) * src + (0.5_dp - dlt) * ca, dp))
    end do
    sa = atan2(aimag(za), real(za, dp)); sb = atan2(aimag(zb), real(zb, dp)); cb = sb - sa
    write (*, '(a, f8.4, a, es10.3, a, es10.3, a, es10.3)') '  light time across d (ps) ', dc * 1.0e12_dp, &
      '; its fraction of the run ', dlt, '; the switch moves by (rad) ', cb, '; v/c of the arms ', 2.0_dp * h / tau / c
    call check(abs(cb - dlt * (src - reg)) < 5.0e-16_dp .and. abs(cb) < 1.0e-13_dp, &
      'K5 read as a retarded potential, the switch moves by the light time''s fraction of the separation and no more')
  end subroutine part_k

  subroutine part_k_grains()
    ! K6 and K7: the grains of the body, and the empty level. Constants as in part_k; carbon 12 for the grains.
    real(dp), parameter :: g = 6.67430e-11_dp, hbar = 1.054571817e-34_dp, m = 1.0e-14_dp, tau = 2.5_dp
    real(dp), parameter :: rr = 1.0e-6_dp, dl = 250.0e-6_dp, amu = 1.66053906660e-27_dp, kb = 1.380649e-23_dp
    real(dp), parameter :: rrms = 2.4702e-15_dp, thd = 2230.0_dp, rhod = 3500.0_dp
    integer, parameter :: ns = 1000000
    real(dp) :: mc, nn, ru, sig, q0, gmc2, near, ph, bare, smr, smrs, acc, x(3), y(3), u1, u2, dr, aws, alat(3)
    real(dp) :: s, cont, reff, lat, rx, rat, rcross, ratprev, d101, xl(3), wl(3), xs, ea, eb, gm2, phr(2, 3)
    real(dp), allocatable :: pts(:, :)
    integer :: i, j, k, l, np, lc(3), sp, kk
    logical :: ok
    mc = 12.0_dp * amu; nn = m / mc; ru = sqrt(5.0_dp / 3.0_dp) * rrms
    q0 = overlap_quad(0.0_dp); gmc2 = g * mc ** 2
    near = q0 * g * m ** 2 / rr * tau / hbar
    ph = (bind(g * m ** 2, rr, 0.0_dp) - bind(g * m ** 2, rr, dl)) * tau / hbar
    ! bare nuclei: each a uniform sphere of radius sqrt(5/3) r_rms, overlapping its own copy in the source
    bare = nn * q0 * gmc2 / ru * tau / hbar
    ! nuclei spread over their zero-point motion: a Gaussian of width sig in each direction (Debye model at T = 0);
    ! the binding of a grain on its copy is G mc^2 times the mean of 1/|x - y| over independent draws of x and y
    sig = sqrt(3.0_dp * hbar ** 2 / (4.0_dp * mc * kb * thd))
    acc = 0.0_dp
    do i = 1, ns
      do k = 1, 3
        u1 = max(rnd(), 1.0e-300_dp); u2 = rnd(); x(k) = sig * sqrt(-2.0_dp * log(u1)) * cos(2.0_dp * pi * u2)
        u1 = max(rnd(), 1.0e-300_dp); u2 = rnd(); y(k) = sig * sqrt(-2.0_dp * log(u1)) * cos(2.0_dp * pi * u2)
      end do
      dr = sqrt(sum((x - y) ** 2)); acc = acc + 1.0_dp / dr
    end do
    smrs = nn * gmc2 * (acc / ns) * tau / hbar
    smr = nn * gmc2 / (sig * sqrt(pi)) * tau / hbar
    ! the lattice: the binding between different grains of a cubic lattice sphere, summed pair by pair, against the
    ! continuum of the same count and density; alpha is the shortfall per grain in units of 1 / a_ws
    lc = [8, 12, 16]; allocate (pts(3, 40000))
    do l = 1, 3
      np = 0
      do i = -lc(l), lc(l)
        do j = -lc(l), lc(l)
          do k = -lc(l), lc(l)
            if (i * i + j * j + k * k <= lc(l) * lc(l)) then
              np = np + 1; pts(:, np) = [real(i, dp), real(j, dp), real(k, dp)]
            end if
          end do
        end do
      end do
      s = 0.0_dp
      do i = 1, np - 1
        do j = i + 1, np
          s = s + 2.0_dp / sqrt(sum((pts(:, i) - pts(:, j)) ** 2))
        end do
      end do
      aws = (3.0_dp / (4.0_dp * pi)) ** (1.0_dp / 3.0_dp); reff = aws * real(np, dp) ** (1.0_dp / 3.0_dp)
      cont = real(np, dp) ** 2 * q0 / reff
      alat(l) = (cont - s) * aws / real(np, dp)
    end do
    deallocate (pts)
    aws = rr / nn ** (1.0_dp / 3.0_dp)
    lat = -alat(3) * gmc2 * nn / aws * tau / hbar
    ! the radius at diamond density below which the bare grains outweigh the continuum, by scanning
    rcross = -1.0_dp; ratprev = -1.0_dp
    do i = 0, 4000
      rx = 1.0e-9_dp * 10.0_dp ** (i / 1000.0_dp)
      rat = ((4.0_dp / 3.0_dp) * pi * rx ** 3 * rhod / mc) * gmc2 / ru / (((4.0_dp / 3.0_dp) * pi * rx ** 3 * rhod) ** 2 * g / rx)
      if (ratprev > 1.0_dp .and. rat <= 1.0_dp) rcross = rx
      ratprev = rat
    end do
    d101 = (bind(g * m ** 2, 1.01_dp * rr, 0.0_dp) - bind(g * m ** 2, 1.01_dp * rr, dl)) * tau / hbar - ph
    write (*, '(a, es11.4, a, f10.3, a, es10.3)') '  grains of carbon 12 in the body ', nn, &
      '; continuum phase (rad) ', ph, '; uniform radius of a nucleus (m) ', ru
    write (*, '(a, f8.5, a, es9.2, a, es10.3, a, es9.2, a, es9.2, a)') '  bare nuclei add (rad) ', bare, &
      ', a share ', bare / ph, '; zero-point width (m) ', sig, ', spread nuclei add (rad) ', smrs, ' (sampled; Gaussian form ', &
      smr, ')'
    write (*, '(a, 3f7.3, a, es10.3, a, f6.2, a, f8.5)') '  lattice shortfall per grain at 8, 12, 16 sites (1/a_ws) ', alat, &
      '; lattice term (rad) ', lat, '; grains outweigh the continuum below (nm) ', rcross * 1.0e9_dp, &
      '; a 1 per cent radius moves the phase (rad) ', d101
    ok = bare > 0.0_dp .and. bare / ph < 1.0e-3_dp .and. abs(smrs / smr - 1.0_dp) < 1.0e-2_dp .and. smrs < bare
    ok = ok .and. all(alat > 0.5_dp) .and. all(alat < 3.0_dp) .and. abs(lat) < 1.0e-5_dp
    ok = ok .and. rcross > 1.0e-8_dp .and. rcross < 4.0e-8_dp .and. (bare + abs(lat)) < 0.1_dp * abs(d101)
    call check(ok, 'K6 the grains move the one-mass phase by under a thousandth, fixed by measured radii, with no cutoff')
    ! K7: one body, three levels pulled with +f, 0, -f displacing their arms by +dl, 0, -dl; two splits at equal weights,
    ! split A as m = 0 and m = +1 (levels 2 and 1), split B as m = +1 and m = -1 (levels 1 and 3)
    gm2 = g * m ** 2; xl = [dl, 0.0_dp, -dl]
    do sp = 1, 2
      if (sp == 1) then
        i = 2; j = 1
      else
        i = 1; j = 3
      end if
      ! the trace: every level weighed 1/3, filled or empty
      xs = sum(xl) / 3.0_dp
      phr(sp, 1) = (bind(gm2, rr, abs(xl(i) - xs)) - bind(gm2, rr, abs(xl(j) - xs))) * tau / hbar
      ! the rival: the filled levels alone, each weighed 1/2
      xs = 0.5_dp * (xl(i) + xl(j))
      phr(sp, 2) = (bind(gm2, rr, abs(xl(i) - xs)) - bind(gm2, rr, abs(xl(j) - xs))) * tau / hbar
      ! the mean field: the source spread over the two arms with their weights
      wl = 0.0_dp; wl(i) = 0.5_dp; wl(j) = 0.5_dp; ea = 0.0_dp; eb = 0.0_dp
      do kk = 1, 3
        if (wl(kk) > 0.0_dp) then
          ea = ea + wl(kk) * bind(gm2, rr, abs(xl(i) - xl(kk))); eb = eb + wl(kk) * bind(gm2, rr, abs(xl(j) - xl(kk)))
        end if
      end do
      phr(sp, 3) = (ea - eb) * tau / hbar
    end do
    write (*, '(a, 2f10.3, a, 2f8.3, a, 2f8.3)') '  split m = 0 with +1, and +1 with -1 (rad): the trace ', phr(1, 1), &
      abs(phr(2, 1)), '; the filled levels ', abs(phr(1, 2)), abs(phr(2, 2)), '; the mean field ', abs(phr(1, 3)), abs(phr(2, 3))
    call check(abs(phr(1, 1) - ph) < 1.0e-9_dp * ph .and. abs(phr(2, 1)) < 1.0e-9_dp .and. maxval(abs(phr(:, 2:3))) < 1.0e-9_dp, &
      'K7 the empty level parts the trace from every rival on one body: 189 rad on one split, 0 on the other')
  end subroutine part_k_grains

  subroutine part_l()
    ! L. The frequency rule, the values, the ledger and the law: Parts XI to XVI of the kernel, run on numbers.
    call part_l1()
    call part_l2()
    call part_l3()
    call part_l4()
    call part_l5()
    call part_l6()
    call part_l7()
  end subroutine part_l

  subroutine part_l1()
    ! L1. The protocol of Frauchiger and Renner on the four states (coin r, record s), index 2 r + s, r = 0 heads and
    !   s = 0 the down record. The state and the four directions are built from their one-system parts, and each weight
    !   is an amplitude added up and squared. Then random nonnegative tables of the sixteen joint records
    !   (r, z, wbar, w), index 8 r + 4 z + 2 wbar + w, are drawn, sparse so that every corner is reached, and the
    !   halting weight of each is set against the sum of its three certainty weights.
    real(dp) :: psi(0:3), hd(0:1), tl(0:1), okb(0:1), dn(0:1), up(0:1), okv(0:1), ev(0:3, 4), pr(4), p(0:15)
    real(dp) :: pa, pb, pc, pd, worst
    integer :: r, s, k, t, z, wb, w
    psi = 0.0_dp; psi(0) = 1.0_dp / sqrt(3.0_dp); psi(2) = psi(0); psi(3) = psi(0)
    hd = [1.0_dp, 0.0_dp]; tl = [0.0_dp, 1.0_dp]; okb = [1.0_dp, -1.0_dp] / sqrt(2.0_dp)
    dn = [1.0_dp, 0.0_dp]; up = [0.0_dp, 1.0_dp]; okv = [1.0_dp, -1.0_dp] / sqrt(2.0_dp)
    do r = 0, 1
      do s = 0, 1
        ev(2 * r + s, 1) = okb(r) * dn(s); ev(2 * r + s, 2) = hd(r) * up(s)
        ev(2 * r + s, 3) = tl(r) * okv(s); ev(2 * r + s, 4) = okb(r) * okv(s)
      end do
    end do
    do k = 1, 4
      pr(k) = dot_product(ev(:, k), psi) ** 2
    end do
    worst = -1.0e30_dp
    do t = 1, 100000
      do k = 0, 15
        p(k) = rnd() ** 8
      end do
      p = p / sum(p)
      pa = 0.0_dp; pb = 0.0_dp; pc = 0.0_dp; pd = 0.0_dp
      do r = 0, 1
        do z = 0, 1
          do wb = 0, 1
            do w = 0, 1
              k = 8 * r + 4 * z + 2 * wb + w
              if (z == 0 .and. wb == 0) pa = pa + p(k)
              if (r == 0 .and. z == 1) pb = pb + p(k)
              if (r == 1 .and. w == 0) pc = pc + p(k)
              if (wb == 0 .and. w == 0) pd = pd + p(k)
            end do
          end do
        end do
      end do
      worst = max(worst, pd - (pa + pb + pc))
    end do
    write (*, '(a, 4f11.7)') '  Frauchiger and Renner, weights of the pairs A, B, C and of the halting pair D', pr
    write (*, '(a, f10.6, a, f10.7)') '  100000 random ledgers: largest halting weight less the three certainty weights', &
      worst, '; under the frequency rule', pr(4) - sum(pr(1:3))
    call check(maxval(abs(pr(1:3))) < 1.0e-15_dp .and. abs(pr(4) - 1.0_dp / 12.0_dp) < 1.0e-15_dp .and. worst <= 0.0_dp, &
      'L1 the frequency rule gives the halting pair 1/12 and its three certainties 0; no nonnegative ledger does')
  end subroutine part_l1

  subroutine part_l2()
    ! L2. The eighteen rays and nine tetrads of block KS4: every pair within a tetrad orthogonal, every ray in exactly
    !   two tetrads. Then every assignment of 0 and 1 to the rays, all 2^18 of them, is tried against the rule of one 1
    !   in each tetrad. The rival drops one tetrad, each in turn, and counts the assignments the other eight allow.
    integer, parameter :: ray(4, 18) = reshape([0, 0, 1, -1, 0, 0, 1, 0, 0, 0, 1, 1, 0, 1, -1, 0, 0, 1, 0, -1, &
      0, 1, 0, 0, 0, 1, 0, 1, 1, -1, -1, -1, 1, -1, -1, 1, 1, -1, 0, 0, 1, 0, 0, -1, 1, 0, 0, 0, 1, 0, 0, 1, &
      1, 0, 1, 0, 1, 1, -1, -1, 1, 1, -1, 1, 1, 1, 1, -1, 1, 1, 1, 1], [4, 18])
    integer, parameter :: tet(4, 9) = reshape([7, 9, 14, 15, 1, 10, 15, 18, 4, 9, 11, 18, 3, 10, 16, 17, &
      2, 5, 7, 12, 1, 3, 6, 12, 4, 8, 13, 17, 5, 8, 14, 16, 2, 6, 11, 13], [4, 9])
    integer :: a, i, j, k, m, nbad, cnt(18), nsol, ndrop(9), ones
    logical :: good, okt(9)
    nbad = 0; cnt = 0
    do k = 1, 9
      do i = 1, 4
        cnt(tet(i, k)) = cnt(tet(i, k)) + 1
        do j = i + 1, 4
          if (dot_product(ray(:, tet(i, k)), ray(:, tet(j, k))) /= 0) nbad = nbad + 1
        end do
      end do
    end do
    nsol = 0; ndrop = 0
    do a = 0, 2 ** 18 - 1
      do k = 1, 9
        ones = 0
        do i = 1, 4
          if (btest(a, tet(i, k) - 1)) ones = ones + 1
        end do
        okt(k) = ones == 1
      end do
      if (all(okt)) nsol = nsol + 1
      do m = 1, 9
        good = .true.
        do k = 1, 9
          if (k /= m .and. .not. okt(k)) good = .false.
        end do
        if (good) ndrop(m) = ndrop(m) + 1
      end do
    end do
    write (*, '(a, i0, a, i0, a, i0)') '  18 rays, 9 tetrads: pairs in a tetrad not orthogonal ', nbad, &
      '; tetrads per ray from ', minval(cnt), ' to ', maxval(cnt)
    write (*, '(a, i0, a, i0, a, i0)') '  of 262144 assignments of 0 and 1, one 1 in every tetrad: ', nsol, &
      '; one tetrad dropped (the rival), allowed from ', minval(ndrop), ' to ', maxval(ndrop)
    call check(nbad == 0 .and. minval(cnt) == 2 .and. maxval(cnt) == 2 .and. nsol == 0 .and. minval(ndrop) > 0, &
      'L2 no assignment of 0 and 1 to the eighteen rays puts one 1 in every tetrad; drop any one tetrad and some do')
  end subroutine part_l2

  subroutine part_l3()
    ! L3. The law of block Wigner on numbers, in C^4: a random unitary U, built by Gram-Schmidt from a random complex
    !   matrix, and the conjugation K of every coordinate, alone and after U, applied to random pairs of unit vectors,
    !   the transition probability |<x, y>|^2 read before and after. K is not linear: K(i x) is not i K(x). The rival
    !   conjugates one coordinate only, a mixed choice of the sign the kernel proves global.
    integer, parameter :: n = 4
    complex(dp), parameter :: ci = (0.0_dp, 1.0_dp)
    complex(dp) :: u(n, n), x(n), y(n), ux(n), uy(n), q(n)
    real(dp) :: dkeep, drival, p0, nl, nlmin, nlmax
    integer :: i, j, t
    do j = 1, n
      do i = 1, n
        u(i, j) = crnd()
      end do
      do i = 1, j - 1
        u(:, j) = u(:, j) - dot_product(u(:, i), u(:, j)) * u(:, i)
      end do
      u(:, j) = u(:, j) / sqrt(real(dot_product(u(:, j), u(:, j)), dp))
    end do
    dkeep = 0.0_dp; drival = 0.0_dp; nlmin = 1.0e30_dp; nlmax = 0.0_dp
    do t = 1, 100000
      do i = 1, n
        x(i) = crnd(); y(i) = crnd()
      end do
      x = x / sqrt(real(dot_product(x, x), dp)); y = y / sqrt(real(dot_product(y, y), dp))
      p0 = abs(dot_product(x, y)) ** 2
      ux = matmul(u, x); uy = matmul(u, y)
      dkeep = max(dkeep, abs(abs(dot_product(ux, uy)) ** 2 - p0))
      dkeep = max(dkeep, abs(abs(dot_product(conjg(x), conjg(y))) ** 2 - p0))
      ux = matmul(u, conjg(x)); uy = matmul(u, conjg(y))
      dkeep = max(dkeep, abs(abs(dot_product(ux, uy)) ** 2 - p0))
      ux = x; uy = y; ux(1) = conjg(x(1)); uy(1) = conjg(y(1))
      drival = max(drival, abs(abs(dot_product(ux, uy)) ** 2 - p0))
      q = conjg(ci * x) - ci * conjg(x)
      nl = sqrt(real(dot_product(q, q), dp))
      nlmin = min(nlmin, nl); nlmax = max(nlmax, nl)
    end do
    write (*, '(a, es10.3, a, f9.6, a, f9.6)') '  100000 random pairs in C^4: largest change of |<x, y>|^2 under U, K and U K', &
      dkeep, '; |K(i x) - i K(x)| from', nlmin, ' to', nlmax
    write (*, '(a, f9.5)') '  one coordinate conjugated (the rival): largest change of |<x, y>|^2', drival
    call check(dkeep < 1.0e-13_dp .and. abs(nlmin - 2.0_dp) < 1.0e-12_dp .and. abs(nlmax - 2.0_dp) < 1.0e-12_dp .and. &
      drival > 0.1_dp, 'L3 a unitary and an antiunitary law keep every transition probability; a mixed conjugation does not')
  end subroutine part_l3

  subroutine part_l4()
    ! L4. Dimension two, where the frame premise does not force the rule. On the unit vectors s of C^2, z(s) the third
    !   coordinate of the Bloch vector, the weight f(s) = (1 + z^3)/2 is summed over random frames {s, t}, t the unit
    !   vector perpendicular to s. Every quadratic form <s, rho s> is affine in the Bloch vector, so along a meridian it
    !   is a + b cos th + c sin th; a scan over a, b and c finds how near the best of them comes to f.
    complex(dp) :: s(2), tt(2)
    real(dp) :: nz1, nz2, fsum, worst, best, dev, a, b, c, cs(0:719), sn(0:719), fv(0:719)
    integer :: t, ia, ib, ic, k
    worst = 0.0_dp
    do t = 1, 100000
      s = [crnd(), crnd()]; s = s / sqrt(real(dot_product(s, s), dp))
      tt = [-conjg(s(2)), conjg(s(1))]
      nz1 = abs(s(1)) ** 2 - abs(s(2)) ** 2; nz2 = abs(tt(1)) ** 2 - abs(tt(2)) ** 2
      fsum = (1.0_dp + nz1 ** 3) / 2.0_dp + (1.0_dp + nz2 ** 3) / 2.0_dp
      worst = max(worst, abs(fsum - 1.0_dp) + abs(dot_product(s, tt)))
    end do
    do k = 0, 719
      cs(k) = cos(2.0_dp * pi * real(k, dp) / 720.0_dp); sn(k) = sin(2.0_dp * pi * real(k, dp) / 720.0_dp)
      fv(k) = (1.0_dp + cs(k) ** 3) / 2.0_dp
    end do
    best = 1.0e30_dp
    do ia = 0, 40
      a = 0.3_dp + 0.01_dp * real(ia, dp)
      do ib = 0, 150
        b = 0.005_dp * real(ib, dp)
        do ic = -20, 20
          c = 0.01_dp * real(ic, dp)
          dev = 0.0_dp
          do k = 0, 719
            dev = max(dev, abs(fv(k) - (a + b * cs(k) + c * sn(k))))
            if (dev >= best) exit
          end do
          best = min(best, dev)
        end do
      end do
    end do
    write (*, '(a, es10.3, a, f9.6)') '  one qubit, f = (1 + z^3)/2 on 100000 random frames: largest |f(s) + f(t) - 1|', worst, &
      '; the nearest quadratic form, by a scan, off by', best
    call check(worst < 1.0e-14_dp .and. best > 0.12_dp, &
      'L4 in dimension two a weight sums to one on every frame and is no quadratic form: the premise needs three')
  end subroutine part_l4

  subroutine part_l5()
    ! L5. A function of the point has no canonical partner. On a seat of n points, 2 to 8, the functions of the points
    !   are the vectors of length n, and a function f acts on them by multiplying, point by point. A linear map P of
    !   them is a random n by n matrix. The commutator P f - f P is applied, by matrix products, to the function of
    !   each single point x, the vector one at x and zero elsewhere, and read at x, where the identity gives one. Beside it the rival: on the
    !   polynomials of degree below 12, where no single point is read, the derivative D and the multiplication X by the
    !   variable are applied to random polynomials as maps of their coefficients, and D X p - X D p is set against p.
    real(dp) :: pm(8, 8), fv(8), e(8), w(8), at, gap, rv, pc(0:11), xp(0:12), dxp(0:11), dpc(0:10), xdp(0:11)
    integer :: n, t, i, j, x, k
    at = 0.0_dp; gap = 1.0e30_dp
    do t = 1, 10000
      n = 2 + mod(t, 7)
      do i = 1, n
        fv(i) = 2.0_dp * rnd() - 1.0_dp
        do j = 1, n
          pm(i, j) = 2.0_dp * rnd() - 1.0_dp
        end do
      end do
      do x = 1, n
        e = 0.0_dp; e(x) = 1.0_dp
        w(1:n) = matmul(pm(1:n, 1:n), fv(1:n) * e(1:n)) - fv(1:n) * matmul(pm(1:n, 1:n), e(1:n))
        at = max(at, abs(w(x)))
        gap = min(gap, abs(w(x) - e(x)))
      end do
    end do
    rv = 0.0_dp
    do t = 1, 10000
      do k = 0, 11
        pc(k) = 2.0_dp * rnd() - 1.0_dp
      end do
      xp = 0.0_dp; xp(1:12) = pc(0:11)
      do k = 0, 11
        dxp(k) = real(k + 1, dp) * xp(k + 1)
      end do
      do k = 0, 10
        dpc(k) = real(k + 1, dp) * pc(k + 1)
      end do
      xdp = 0.0_dp; xdp(1:11) = dpc(0:10)
      rv = max(rv, maxval(abs(dxp - xdp - pc)))
    end do
    write (*, '(a, es10.3, a, f9.6)') &
      '  seat of 2 to 8 points, 10000 random linear maps and functions: commutator at the function of each point, read there,'// &
      ' largest', at, '; least distance from the identity there', gap
    write (*, '(a, es10.3)') '  polynomials of degree below 12, no point read (the rival): largest |(D X - X D) p - p|', rv
    call check(at < 1.0e-15_dp .and. gap > 0.999999_dp .and. rv < 1.0e-12_dp, &
      'L5 no linear map has commutator a nonzero multiple of one with a function of the point; on the polynomials one does')
  end subroutine part_l5

  subroutine part_l6()
    ! L6. The registered protocol of Frauchiger and Renner. Each friend's record registered, a run holds coin and record
    !   in one of the states (h, down), (t, down), (t, up), built as products of one-system vectors, with the weight the
    !   reversible state gives it. The four pairs are weighed by the rule on that mixture, each an amplitude added up
    !   and squared. Then the table of the sixteen joint records (r, z, wbar, w) is built: the weight of the registered
    !   state times the squared amplitude of each outer outcome on its own laboratory, and its four marginals are set
    !   against the four weights.
    real(dp) :: psi(0:3), cn(0:1, 0:1), rc(0:1, 0:1), wbd(0:1, 0:1), wd(0:1, 0:1), st(0:3), ev(0:3, 4), pr(4), p(0:15)
    real(dp) :: q(4), rho
    integer :: r, s, k, z, wb, w, i, j
    psi = 0.0_dp; psi(0) = 1.0_dp / sqrt(3.0_dp); psi(2) = psi(0); psi(3) = psi(0)
    cn(0, :) = [1.0_dp, 0.0_dp]; cn(1, :) = [0.0_dp, 1.0_dp]
    rc(0, :) = [1.0_dp, 0.0_dp]; rc(1, :) = [0.0_dp, 1.0_dp]
    wbd(0, :) = [1.0_dp, -1.0_dp] / sqrt(2.0_dp); wbd(1, :) = [1.0_dp, 1.0_dp] / sqrt(2.0_dp)
    wd(0, :) = [1.0_dp, -1.0_dp] / sqrt(2.0_dp); wd(1, :) = [1.0_dp, 1.0_dp] / sqrt(2.0_dp)
    do r = 0, 1
      do s = 0, 1
        ev(2 * r + s, 1) = wbd(0, r) * rc(0, s); ev(2 * r + s, 2) = cn(0, r) * rc(1, s)
        ev(2 * r + s, 3) = cn(1, r) * wd(0, s); ev(2 * r + s, 4) = wbd(0, r) * wd(0, s)
      end do
    end do
    pr = 0.0_dp; p = 0.0_dp
    do r = 0, 1
      do z = 0, 1
        do i = 0, 1
          do j = 0, 1
            st(2 * i + j) = cn(r, i) * rc(z, j)
          end do
        end do
        rho = dot_product(st, psi) ** 2
        do k = 1, 4
          pr(k) = pr(k) + rho * dot_product(ev(:, k), st) ** 2
        end do
        do wb = 0, 1
          do w = 0, 1
            p(8 * r + 4 * z + 2 * wb + w) = rho * dot_product(wbd(wb, :), cn(r, :)) ** 2 * dot_product(wd(w, :), rc(z, :)) ** 2
          end do
        end do
      end do
    end do
    q = 0.0_dp
    do r = 0, 1
      do z = 0, 1
        do wb = 0, 1
          do w = 0, 1
            k = 8 * r + 4 * z + 2 * wb + w
            if (z == 0 .and. wb == 0) q(1) = q(1) + p(k)
            if (r == 0 .and. z == 1) q(2) = q(2) + p(k)
            if (r == 1 .and. w == 0) q(3) = q(3) + p(k)
            if (wb == 0 .and. w == 0) q(4) = q(4) + p(k)
          end do
        end do
      end do
    end do
    write (*, '(a, 4f11.7)') '  registered protocol, weights of A, B, C and D by the rule on its mixture', pr
    write (*, '(a, es10.3, a, f10.7, a, f10.7)') '  its table of the sixteen records: marginals off the weights by', &
      maxval(abs(q - pr)), '; least cell', minval(p), '; total', sum(p)
    call check(maxval(abs(q - pr)) < 1.0e-15_dp .and. minval(p) >= 0.0_dp .and. abs(sum(p) - 1.0_dp) < 1.0e-15_dp .and. &
      abs(pr(4) - 0.25_dp) < 1.0e-15_dp .and. pr(1) > 0.3_dp, &
      'L6 registered, the protocol weighs its pairs 1/3, 0, 1/3, 1/4, and one table of its records gives them')
  end subroutine part_l6

  subroutine part_l7()
    ! L7. A system of two outcomes carried with a marker of two outcomes. On random unit phi and chi of C^2 the state is
    !   their product on C^4, index 2 i + j. The system is registered along a random unit a; the rule on C^4, the
    !   squared overlap with the state, is summed over a random frame u0, u1 of the marker, the products a x u0 and
    !   a x u1 built coordinate by coordinate, and set against |<phi, a>|^2. Beside it the rival: the marker read along
    !   u0 alone.
    complex(dp) :: ph(2), ch(2), a(2), u0(2), u1(2), ps(4), s0(4), s1(4)
    real(dp) :: worst, rival, fa
    integer :: t, i, j
    worst = 0.0_dp; rival = 0.0_dp
    do t = 1, 100000
      ph = [crnd(), crnd()]; ph = ph / sqrt(real(dot_product(ph, ph), dp))
      ch = [crnd(), crnd()]; ch = ch / sqrt(real(dot_product(ch, ch), dp))
      a = [crnd(), crnd()]; a = a / sqrt(real(dot_product(a, a), dp))
      u0 = [crnd(), crnd()]; u0 = u0 / sqrt(real(dot_product(u0, u0), dp)); u1 = [-conjg(u0(2)), conjg(u0(1))]
      do i = 1, 2
        do j = 1, 2
          ps(2 * (i - 1) + j) = ph(i) * ch(j); s0(2 * (i - 1) + j) = a(i) * u0(j); s1(2 * (i - 1) + j) = a(i) * u1(j)
        end do
      end do
      fa = abs(dot_product(ph, a)) ** 2
      worst = max(worst, abs(abs(dot_product(ps, s0)) ** 2 + abs(dot_product(ps, s1)) ** 2 - fa))
      rival = max(rival, abs(abs(dot_product(ps, s0)) ** 2 - fa))
    end do
    write (*, '(a, es10.3, a, f9.6)') &
      '  100000 products phi x chi in C^4: rule summed over a frame of the marker off |<phi, a>|^2 by', &
      worst, '; the marker read along one direction (the rival) off by up to', rival
    call check(worst < 1.0e-14_dp .and. rival > 0.5_dp, &
      'L7 the rule on the product, summed over a frame of the marker, gives a system of two outcomes its squared overlap')
  end subroutine part_l7

  complex(dp) function corr2(psi, a, b)
    ! The expectation <psi| a (x) b |psi> of a joint registration, a on the near system, b on the far, the amplitude
    ! of near outcome i and far outcome j stored at 2 i + j.
    complex(dp), intent(in) :: psi(0:3), a(2, 2), b(2, 2)
    complex(dp) :: phi(0:3)
    integer :: i, j, k, l
    phi = (0.0_dp, 0.0_dp)
    do i = 0, 1
      do j = 0, 1
        do k = 0, 1
          do l = 0, 1
            phi(2 * i + j) = phi(2 * i + j) + a(i + 1, k + 1) * b(j + 1, l + 1) * psi(2 * k + l)
          end do
        end do
      end do
    end do
    corr2 = dot_product(psi, phi)
  end function corr2

  subroutine random_unit6(x)
    real(dp), intent(out) :: x(6)
    integer :: k
    do k = 1, 6
      x(k) = 2.0_dp * rnd() - 1.0_dp
    end do
    x = x / sqrt(sum(x ** 2))
  end subroutine random_unit6
end program quantum_mechanics_twin
