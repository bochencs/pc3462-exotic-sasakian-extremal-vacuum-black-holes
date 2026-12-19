#!/usr/bin/env python3
"""Exact coordinate Ricci check on products of round spheres in D=7,9.

Set x_i = cos(theta_i) and use tau = P*t to avoid radicals.  At all
radii it suffices to check x_i = 0, by transitivity of the product of
sphere rotations with local compensating connection gauge shifts.
The fibre angle is normalized so eta = dz + 2/m sum x_i dphi_i.

For T = r^m V and Q = r^(m+2) T, both g and its inverse have common
denominator Q and numerator degree <= deg(Q)+2 in r at fixed angles.
Indeed the (tau,eta) block has entries
  -(1+r^2-(A+C)r^(2-m))/P^2, -r^(2-m), r^2 B
and determinant -r^2 V/P^2. The radial entries are 1/V and V.
The other directions and angular basis changes preserve the bound.
Two derivatives of a metric entry therefore use denominator Q^3
and numerator degree <= 3 deg(Q)+2. A Christoffel symbol uses Q^3
and degree <= 3 deg(Q)+4. Its derivative uses Q^4 and degree at most
4 deg(Q)+4. Thus Q^6 (Ric + m g) is polynomial of degree <= 6 deg(Q)+8.
Checking more distinct radii than that degree proves the identity
off the horizon. Regularity and causal properties require the proof.
"""
from fractions import Fraction as F


def check(ok, label):
    if not ok:
        raise ArithmeticError(label)


def jets(m, r):
    """Return metric, inverse and first and second derivatives at the equator."""
    n = m + 1
    indices = range(n)
    r = F(r)
    c, a = m - 1, m + 1
    p2 = c * (a + c)
    T, R, Z = 0, 1, 2
    pairs = [(j, j + 1) for j in range(3, n, 2)]
    zero = lambda: [[0] * n for _ in indices]
    g, inv = zero(), zero()
    dg = [zero() for _ in indices]
    dd = [[zero() for _ in indices] for _ in indices]

    def jet(*terms):
        return tuple(sum(b * coeff * r ** (k - order)
                         for b, k in terms
                         for coeff in ((1, k, k * (k - 1))[order],))
                     for order in range(3))

    def fill(i, j, values):
        g[i][j] = g[j][i] = values[0]
        dg[R][i][j] = dg[R][j][i] = values[1]
        dd[R][R][i][j] = dd[R][R][j][i] = values[2]

    v, vp, vpp = jet((1, 0), (1, 2), (-a, 2-m), (c, -m))
    check(v > 0, "bad exterior sample")
    fill(R, R, (1/v, -vp/v**2, 2*vp**2/v**3 - vpp/v**2))
    inv[R][R] = v
    fill(T, T, jet((-F(1, p2), 0), (-F(1, p2), 2), (F(a+c, p2), 2-m)))
    fill(T, Z, jet((-1, 2-m)))
    fill(Z, Z, jet((1, 2), (c, 2-m)))
    det = g[T][T]*g[Z][Z] - g[T][Z]**2
    check(det == -r**2*v/p2, "incorrect time-fibre determinant")
    inv[T][T], inv[Z][Z] = g[Z][Z]/det, g[T][T]/det
    inv[T][Z] = inv[Z][T] = -g[T][Z]/det

    h = F(2, m)
    for x, phi in pairs:
        for i in (x, phi):
            fill(i, i, jet((F(1, m), 2)))
            inv[i][i] = m/r**2
        dd[x][x][x][x] = 2*g[x][x]
        dd[x][x][phi][phi] = -2*g[phi][phi]
        for i in (Z, T):
            dg[x][phi][i] = dg[x][i][phi] = h*g[Z][i]
            for k, l in ((R, x), (x, R)):
                dd[k][l][phi][i] = dd[k][l][i][phi] = h*dg[R][Z][i]
    for x, phi in pairs:
        for y, psi in pairs:
            dd[x][y][phi][psi] += h*h*g[Z][Z]
            dd[y][x][phi][psi] += h*h*g[Z][Z]
    return g, inv, dg, dd

def ricci_check(m, r):
    g, inv, dg, dd = jets(m, r)
    I = range(m + 1)
    nz = [[j for j in I if inv[i][j]] for i in I]
    for i in I:
        for j in I:
            check(sum(inv[i][k]*g[k][j] for k in nz[i]) == int(i == j),
                  "inverse metric")

    def connection(k, i, j):
        return sum(inv[k][l] * (dg[i][l][j]+dg[j][i][l]-dg[l][i][j])
                   for l in nz[k]) * F(1, 2)

    gamma = [[[connection(k, i, j) for j in I] for i in I] for k in I]

    def partial(s, k, i, j):
        # Differentiate the connection with its first index lowered.
        ans = 0
        for l in nz[k]:
            lower = (dd[s][i][l][j]+dd[s][j][i][l]-dd[s][l][i][j]) * F(1, 2)
            lower -= sum(dg[s][l][b] * gamma[b][i][j] for b in I if dg[s][l][b])
            if lower:
                ans += inv[k][l]*lower
        return ans

    trace = [sum(gamma[k][k][i] for k in I) for i in I]
    for i in I:
        for j in I:
            ric = sum(partial(k, k, i, j) - partial(j, k, k, i)
                      + trace[k]*gamma[k][i][j] for k in I)
            ric -= sum(gamma[k][j][b]*gamma[b][k][i] for k in I for b in I
                       if gamma[k][j][b] and gamma[b][k][i])
            check(ric == -m*g[i][j], ("Ricci", m, r, i, j, ric, g[i][j]))


def main():
    for m in (6, 8):
        c, a = m-1, m+1
        p2 = c*(a+c)
        check(1 + 1 - a + c == 0, "horizon value")
        check(2 + (m-2)*a - m*c == 0, "horizon derivative")
        beta = (4 - (m-2)**2*a + m*m*c) // 2
        check(beta == m*(c+1) > 0, "quadratic coefficient")
        k2 = F(m*m*p2, (1+c)**2)
        check(k2 == 2*m*c and k2-beta == k2/2-m, "horizon data")
        degree = 6*(2*m+4) + 8
        for r in range(2, degree + 3):
            ricci_check(m, r)
        print(f"D={m+1}: all {(m+1)**2} Ricci components pass at {degree+1} radii"
              f" (polynomial degree bound {degree}).")
    print("Extremality and near-horizon coefficients pass.")


if __name__ == "__main__":
    main()
