# From compact Sasakian extremal horizons to stationary vacuum exteriors

> **Scope Clarification (Partial Result):** This submission is a **partial result** for PC-3462 covering the odd-dimensional ($D \ge 7$) compact Sasakian horizons of Kunduri–Lucietti Proposition 4.2 (with $h$ proportional to the contact form, transverse Kähler–Einstein metric, and constant $\omega$) realizing globally regular asymptotically locally AdS (or conical) exteriors with boundary $\mathbb{R} \times H$. It does **not** cover the $Y^{p,q}$-type deformations (Proposition 4.3), the lens-space bundles (Proposition 4.4), or the even-dimensional class (i), and therefore does not settle all of class (ii) or the full problem.

## 1. Result and scope

Use the Einstein convention \(\operatorname{Ric}(g)=\Lambda g\), with a round unit two-sphere of Ricci curvature \(+1\). Write the near-horizon metric in the form
\[
 2\,dv\,d\rho+2\rho\,dv\,h+\rho^2 F\,dv^2+\gamma .
\]
Products of one-forms in a line element are symmetric. All manifolds and metrics are smooth.

**Theorem.** Let \(n\ge2,\ m=2n+2\), so spacetime dimension is \(m+1\). For \(\Lambda\le0\), every compact connected Sasakian horizon of the following type has a stationary vacuum extension with a complete degenerate future event horizon, a regular exterior, and a smooth conformal end.

* The horizon section \(H\) carries a unit Killing field \(Z\) with dual \(\theta\), with \(\gamma=q_h+\theta^2\). In flow boxes for \(Z\), \(q_h\) descends to a Kähler metric of real dimension \(m-2\), with Kähler form \(J_h\), and \(d\theta=2\omega J_h\) for a constant \(\omega>0\). Write \(\operatorname{Ric}(q_h)=\lambda q_h\), for a constant \(\lambda>0\).
* The horizon one-form is \(h=k\theta\) for a constant \(k>0\), and
\[
 \operatorname{Ric}(\gamma)=\tfrac12 h\otimes h-\nabla_{(a}h_{b)}+\Lambda\gamma,
 \qquad F=k^2/2+\Lambda .
\]
Here \(\nabla\) is the connection of \(\gamma\). A reversal of \(Z\) and the transverse complex structure accommodates the other sign.

For \(\Lambda<0\) the end is asymptotically locally anti-de Sitter with timelike boundary \(\mathbb R\times H\). For \(\Lambda=0\) the spatial end is asymptotically conical with link \(H\) and admits a future null boundary. The construction does not require the flow of \(Z\) to be periodic. Sections 7 and 8 give uniqueness within two radial classes. The second allows independent deformations of the base factors.

In particular there is a seven-dimensional vacuum black hole with \(\Lambda=-6\) and the nonstatic, squashed \(S^3\times S^2\) Sasakian data over \(\mathbb{CP}^1\times\mathbb{CP}^1\) of Kunduri and Lucietti, *Classification of near-horizon geometries of extremal black holes*, Proposition 4.2 and equation (95). Section 6 constructs this example directly. This answers the existence question for **some** of the stated geometries with a global exterior. It leaves open the stronger problem with standard spherical infinity, either asymptotically flat or asymptotically globally anti-de Sitter.

The starting local metric is the equal-rotation generalized Kerr metric. Gibbons, Lü, Page and Pope, *The general Kerr-de Sitter metrics in all dimensions*, Appendix B, already describe the Kähler–Einstein replacement in that metric. Section 6 identifies the seven-dimensional example explicitly within Section 4 of Bobev, David, Dimitrov and Hong, *AdS₇ black holes and holography*. We make no priority claim for the local metric. The proof below starts from the horizon tensors, constructs the spacetime on the original manifold without changing its identifications, proves the causal characterization of the horizon, and establishes rigidity for a class with an independent radial lapse.

## 2. A curvature computation

Here and below, a transverse metric on a flow box is also used for its pullback, which vanishes on the distinguished vector field. In a local metric
\[
 g_0=\bar g+f^2(dz+A)^2,\qquad f>0,\qquad \mathcal F=dA,
\]
the data on the right are independent of \(z\). Write \(U=f^{-1}\partial_z\) and use horizontal lifts for vectors \(X,Y\) on the base. With indices raised by \(\bar g\),
\[
\begin{aligned}
 \operatorname{Ric}_0(X,Y)&=\overline{\operatorname{Ric}}(X,Y)
  - f^{-1}\overline{\nabla}^2 f(X,Y)
  -\tfrac{f^2}{2}\mathcal F_{Xi}\mathcal F_Y{}^i,\\
 \operatorname{Ric}_0(U,U)&=-f^{-1}\bar\Delta f+\tfrac{f^2}{4}\mathcal F_{ij}\mathcal F^{ij},\\
 \operatorname{Ric}_0(X,U)&=-\tfrac1{2f^2}\bar\nabla^i(f^3\mathcal F_{iX}).
\end{aligned} \tag{1}
\]
For a derivation put \(\ell=\log f\) and \(K_X=(\mathcal F(X,\cdot))^\sharp\). The vertical part of \([X,Y]\) is \(-f\mathcal F(X,Y)U\) and \([X,U]=-X(\ell)U\). The metric connection formula gives
\[
 \nabla_XY=(\bar\nabla_XY)^H-\tfrac f2\mathcal F(X,Y)U,\quad
 \nabla_XU=\tfrac f2K_X,\quad
 \nabla_U X=\tfrac f2K_X+X(\ell)U,\quad
 \nabla_UU=-\bar\nabla\ell .
\]
In \(R(X,Y)=[\nabla_X,\nabla_Y]-\nabla_{[X,Y]}\) these yield
\[
\begin{aligned}
 g_0(R(X,Y)Y,X)&=\bar g(\bar R(X,Y)Y,X)-\tfrac34 f^2\mathcal F(X,Y)^2,\\
 g_0(R(X,U)U,Y)&=-f^{-1}\bar\nabla^2 f(X,Y)+\tfrac14 f^2\bar g(K_X,K_Y),\\
 (R(X,Y)U)^H&=\tfrac12\big((\bar\nabla_X(fK))_Y-(\bar\nabla_Y(fK))_X\big)
                 -f\mathcal F(X,Y)\bar\nabla\ell .
\end{aligned}
\]
Signed orthonormal traces and polarization give (1), also for Lorentzian base.

Apply (1) to the horizon with \(f=1\). Since \(J_h\) is parallel and \(J_{h,ai}J_{h,b}{}^i=q_{h,ab}\), and \(h^\sharp\) is Killing, the vertical and transverse equations give
\[
 (m-2)\omega^2=k^2/2+\Lambda,\qquad \lambda=\Lambda+2\omega^2. \tag{2}
\]
Normalize by setting
\[
 R^2=m/\lambda,\quad \chi=-\Lambda R^2/m,\quad b=m(1+\chi)/2,\quad C=b-1,
 \quad q=q_h/R^2,\quad \eta=\theta/(R\sqrt b),\quad \xi=R\sqrt b\, Z .
\]
Then \(R^2\omega^2=b,\ k^2R^2=2mC\). In each flow box,
\[
 \eta(\xi)=1,\quad d\eta=2J,\quad J=J_h/R^2,\quad
 \operatorname{Ric}(q)=m q.
\]
In particular \(q+\eta^2\) has Ricci tensor \((m-2)(q+\eta^2)\) by (1). All tensors and the flow \(\Phi_s\) of \(\xi\) are globally defined on \(H\). Compactness gives completeness and the flow preserves both \(q\) and \(\eta\).

## 3. Construction and field equations

Set
\[
 A=b+\chi,\qquad P=\sqrt{C(A+\chi C)},\qquad
 B=1+C r^{-m},\qquad V=B+r^2(\chi-A r^{-m}),\qquad W=\frac P{r^m+C}.
 \tag{3}
\]
The letter \(A\) now denotes a constant. Notice \(A+\chi C=2b^2/m\). On \(\mathbb R_v\times(0,+∞)_r\times H\) take
\[
 R^{-2}g=-\frac VB\,dv^2+\frac{2}{\sqrt B}\,dv\,dr+r^2q+r^2 B(\eta-W\,dv)^2. \tag{4}
\]
The \(dv,dr\) block in the displayed coframe has determinant \(-1/B<0\). All coefficients and their inverses in smooth local frames are regular on every compact radial interval inside \(r>0\). The metric has one time direction.

For \(x=r^2\), \(r^m V=x^{n+1}+\chi x^{n+2}-Ax+C\). This strictly convex function on \(x>0\) has value and derivative zero at 1. Hence \(V>0\) away from 1 and
\[
 V=\beta(r-1)^2+O((r-1)^3),\qquad \beta=m(C+\chi)>0. \tag{5}
\]
On either radial interval off 1, write \(v=t+\int\sqrt B\,dr/V\) and send the new point \(z\in H\) to \(\Phi_{\int W\sqrt B\,dr/V}(z)\) in (4). Since this adds \(W\sqrt B\,dr/V\) to the pullback of \(\eta\), the result is
\[
 R^{-2}g=-G^2V\,dt^2+dr^2/V+r^2q+r^2B(\eta-W\,dt)^2,\qquad G=B^{-1/2}. \tag{6}
\]
These are global changes on the open intervals. In particular no time identification accompanies a change of a local fibre coordinate.

We compute for general positive \(G,B,V\) in (6). In this computation all Ricci components refer to \(R^{-2}g\). Define
\[
 D=\frac{B'}{2B},\quad \delta=\frac1r+D,\quad
 \mu=G\sqrt B,\quad M=\mu'/\mu,\quad
 \alpha=\frac{V'}{2V}+G'/G,\quad
 T=\frac{m-1}{r}+D,\quad E=\frac{r^2 B(W')^2}{2G^2}.
\]
Let \(0,1\) denote horizontal lifts of \((G\sqrt V)^{-1}\partial_t,\sqrt V\partial_r\) and \(i\) a unit transverse direction. In (1), \(f=r\sqrt B\), \(\bar g=-G^2V\,dt^2+dr^2/V+r^2q\), and \(\mathcal F=2J-W'\,dr\wedge dt\). Thus
\(\mathcal F_{ab}\mathcal F^{ab}=4(m-2)/r^4-2(W'/G)^2\).
The transverse divergence vanishes by parallelism, and the mixed equation is
\[
 (r^{m+1} B^2 W'/\mu)'=0. \tag{7}
\]
Indeed \(\sqrt{|\det\bar g|}=G r^{m-2}\sqrt{\det q}\) and \(\mathcal F^{rt}=W'/G^2\).

To see the remaining traces, let \(du=dr/\sqrt V,\ a=G\sqrt V,\ d=m-2\), and denote \(u\)-derivatives by dots. In \(-a^2dt^2+du^2+r^2q\) the connection coefficients added to those of \(q\) are
\(\Gamma^u_{tt}=a\dot a,\ \Gamma^t_{ut}=\dot a/a,\ \Gamma^u_{ij}=-r\dot r q_{ij},\ \Gamma^i_{uj}=(\dot r/r)\delta^i_j\), with the symmetric partners. They give base Ricci entries
\[
 \ddot a/a+d\dot a\dot r/(ar),\qquad
 -\ddot a/a-d\ddot r/r,\qquad
 \frac{m-(d-1)\dot r^2}{r^2}-\frac{\ddot r}{r}-\frac{\dot a\dot r}{ar}.
\]
The Hessian entries of \(f\) are \(-\dot a\dot f/a,\ddot f,\dot r\dot f/r\). Consequently (1) gives
\[
\begin{aligned}
 \mathcal R_{00}&=(V\alpha)'+\left(\frac{m-1}r+M\right)V\alpha-E,\\
 \mathcal R_{00}+\mathcal R_{11}&=V\left[(G'/G)T-\delta'-\delta^2\right],\\
 \mathcal R_{ii}&=\frac{m-2B}{r^2}-\frac{V'}r-\left(\frac{m-2}{r}+M\right)\frac Vr,\\
 \mathcal R_{UU}&=-(V\delta)'-\left(\frac{m-1}r+M\right)V\delta
                   +\frac{(m-2)B}{r^2}-E .
\end{aligned} \tag{8}
\]
The horizontal off-diagonal terms vanish, since the electric and magnetic blocks act on orthogonal subspaces and each contraction within a block is diagonal.

For (3) we have \(\mu=1\), \(r^{m+1}B^2W'=-mP\). Put \(y=r^{-m}\). Then
\[
 D=-\frac{mCy}{2rB},\qquad D'+(m+1)D/r+2D^2=0,\qquad
 E=\frac{m^2 C(A+\chi C)y^2}{2B^2}.
\]
The middle identity makes \(\mathcal R_{00}+\mathcal R_{11}=0\), and
\(V'+(m-2)V/r=(m-2B)/r+m\chi r\) gives \(\mathcal R_{ii}=-m\chi\).
For the fibre equation, subtraction of the transverse entry yields
\[
\begin{aligned}
 \mathcal R_{UU}-\mathcal R_{ii}
 &=\frac{mCy}{r^2}-D\left(V'-2V/r-2VD\right)-E,\\
 V'-2V/r-2VD&=-2B/r+mr y(A+\chi C)/B .
\end{aligned}
\]
The first line is therefore zero. Finally
\[
 \mathcal R_{00}-\mathcal R_{UU}
 = (V'/2+V/r)'+\frac{m-1}{r}(V'/2+V/r)-\frac{(m-2)B}{r^2}=2m\chi.
\]
In the last equality the differential expression before the subtraction sends \(r^j\) to \((j+2)(j+m-2)r^{j-2}/2\). This proves the whole Einstein system off 1. Smoothness in (4) extends it to 1, and scaling back gives \(\operatorname{Ric}(g)=\Lambda g\).

## 4. Global exterior and causal boundary

The field \(\partial_v\) is a complete stationary Killing field, timelike for all sufficiently large \(r\), since its squared norm in (4) is \(-V/B+r^2 B W^2\) up to scale. It is genuinely rotating. In (6) the dual of \(\partial_t\) has the form \(a_0(r)dt+a_1(r)\eta\), with \(a_1=-r^2BW\ne0\) up to scale. Its wedge with its derivative has a nonzero \(\eta\wedge d\eta\) component. Time-orient (4) by declaring the null vector \(-\partial_r\) future. This agrees with positive stationarity at the end. There is a global temporal function
\[
 \tau=v-\int_1^r\frac{\sqrt{B(s)}}{1+V(s)}\,ds.
\]
Indeed for \(p=\sqrt B/(1+V)\), \(R^2g^{-1}(d\tau,d\tau)=-2\sqrt B p+Vp^2<0\), and \(d\tau(-\partial_r)>0\). In particular there are no closed causal curves.

On \(r>1\), use instead \(v=u+2\int\sqrt B\,dr/V\) and the flow shift \(2\int W\sqrt B\,dr/V\) as in Section 3. These give an outgoing chart. Put \(s=1/r\). Then
\[
 s^2 R^{-2}g=-s^2(V/B)\,du^2+\frac{2}{\sqrt B}\,du\,ds
             +q+B(\eta-W\,du)^2. \tag{9}
\]
Here \(B=1+Cs^m,\ s^2V=s^2 B+\chi-As^m,\ W=Ps^m/B\), so (9) is smooth and nondegenerate at \(s=0\). For \(\chi>0\) the induced metric is \(-\chi\,du^2+q+\eta^2\), with spacelike conormal of squared norm \(\chi\) in (9). This is an asymptotically locally anti-de Sitter end. Equivalently the sectional curvatures in regular conformal frames tend to \(-\chi/R^2\), as follows from the leading term in the conformal change \(g=R^2s^{-2}\bar g_c\). In a \(g\)-orthonormal frame obtained by scaling a smooth \(\bar g_c\)-orthonormal frame, the leading Riemann tensor is that of constant curvature \(-|ds|_{\bar g_c}^2/R^2\), with the Hessian and curvature terms multiplied by \(s\) and \(s^2\). For \(\chi=0\) the boundary is null, with generator \(\partial_u\). The end in (6) then approaches \(-dt^2+dr^2+r^2(q+\eta^2)\) up to scale. The full range \(u\in\mathbb R\) is present in both cases.

Let \(\mathscr I\) denote this timelike boundary or future null boundary. Every point of \(r>1\) can signal \(\mathscr I\). Indeed the rays of constant \(u\) and fixed angular point in (9), with decreasing \(s\), are future null and reach \(s=0\). They have \(dv/dr=2\sqrt B/V>0\) and cross the boundary transversally in the conformal chart. On the black-hole side, a future causal tangent obeys
\[
 \dot v\ge0,\qquad
 \dot r\le \frac{V}{2\sqrt B}\dot v . \tag{10}
\]
The first inequality follows by pairing with \(-\partial_r\). The second follows by dropping the nonnegative angular terms in (4) for \(\dot v>0\). For \(\dot v=0\) only future multiples of \(-\partial_r\) are possible. The coefficient on the right is smooth and vanishes at 1. Locally the positive part of \(r-1\) has derivative at most a constant times \((r-1)_+\dot v\) almost everywhere. Integration with the factor \(\exp(-\mathrm{const}\cdot v)\) precludes any crossing from \(r\le1\) to \(r>1\). Any curve ending at \(\mathscr I\) would have to enter \(r>1\) at a spacetime point of finite \(v\). Hence the physical part of the causal past of \(\mathscr I\) is exactly \(r>1\), with future event horizon \(r=1\).

For completeness the exterior, including its timelike boundary when \(\chi>0\), has Cauchy slices \(t=\) constant. Indeed \(dt\) is timelike in (6), and on each future causal curve
\[
 \left|\frac{d}{dt}\int^r\sqrt B\,dr/V\right|\le1 .
\]
The radial integral diverges at the horizon, and at the far end as well if \(\chi=0\). When \(\chi>0\) the boundary is included here and the same estimate extends to it in the radial integral coordinate. On any finite time interval the curve thus stays away from the horizon and lies in a compact radial range after inclusion of the timelike end. Its speed on the compact link in \(q+\eta^2\) is bounded by (6), since \(B\ge1\), \(|W|\) is bounded and \(V/(r^2B)\) remains bounded. Hence at any finite endpoint of the time interval the spatial position has a limit and the curve can be continued, using the timelike boundary if necessary. This proves the Cauchy assertion for inextendible causal curves.

There is also a genuine interior singularity along the ingoing rays. In (4) let \(N=-\sqrt B\,\partial_r\). Its metric dual is \(-R^2dv\), so \(N\) is null and affinely geodesic by symmetry of the Hessian of \(v\). An integral curve crosses \(r=1\) and reaches \(r=0\) in finite affine length, since \(\int_0^1 B^{-1/2}dr<∞\). Choose a local \(q\)-unit horizontal field \(Y\) on \(H\) independent of \(r,v\). Then \([N,Y]=0\), and
\[
 2g(\nabla_NY,\cdot)=(\mathcal L_N g)(Y,\cdot)
   =2\frac{N(r)}r\,g(Y,\cdot).
\]
The first equality uses the closed dual of \(N\), and the second follows from \(\eta(Y)=0\) in (4). Thus \(E=Y/(Rr)\) is a parallel unit vector. The curvature convention of Section 2 gives
\[
 g(\operatorname{Riem}(N,E)E,N)=-\frac{N(N(r))}{r}=-\frac{B'}{2r}=\frac{m C}{2 r^{m+2}}.
\]
Indeed \(\operatorname{Riem}(N,Y)N=\nabla_N\nabla_NY\) by the commutator identity. The divergence of this parallel-frame component precludes a smooth geodesic continuation through the endpoint of such a ray.

## 5. Degeneracy and exact near-horizon data

Let \(W_0=W(1)=\sqrt{2C/m}\) and \(K=\partial_v+W_0\xi\). This complete Killing field has dual \(R^2 dr/\sqrt b\) on \(r=1\), and
\[
 R^{-2}g(K,K)=-V/B+r^2B(W_0-W)^2.
\]
Its differential vanishes there. The Killing identity \(\nabla_KK=-\tfrac12\operatorname{grad}g(K,K)\) proves zero surface gravity. Its integral curves extend for the full real affine parameter along the horizon. The level sets of \(v\) on this null hypersurface give smooth compact sections diffeomorphic to \(H\).

Pass to corotating coordinates with the flow shift \(W_0v\), so that \(\eta-W\,dv\) becomes \(\eta+(W_0-W)\,dv\). Use \(\rho=R^2\int_1^r B^{-1/2}dr\), which gives the exact Gaussian null cross term \(2\,dv\,d\rho\). Under \(v\mapsto v/\epsilon,\ \rho\mapsto\epsilon\rho\), Taylor expansion at \(r=1\) gives a smooth limit with coefficients
\[
 \gamma_* = R^2(q+b\eta^2),\quad
 h_* = -b^{3/2} W'(1)\eta,\quad
 F_* = \frac{-\beta+b^2 W'(1)^2}{R^2}.
\]
Since \(W'(1)=-mW_0/b,\ b^2W'(1)^2=2mC\), (2) and (5) give
\[
 \gamma_*=\gamma,\qquad h_*=\sqrt{2mCb}\,\eta=k\theta,\qquad
 F_*=\frac{m(C-\chi)}{R^2}=\frac{k^2}{2}+\Lambda .
\]
This proves the prescribed match of all tensors. In particular \(dh_*=2k\omega J_h\ne0\). The near-horizon generator is not hypersurface orthogonal, since its dual \(d\rho+\rho h_*+\rho^2 F_*dv\) wedged with its differential has the nonzero term \(\rho\,d\rho\wedge dh_*\) in the spatial components. This argument also applies to compact Sasakian data of the inhomogeneous type (9), (13)–(15) of Kunduri and Lucietti, *Extremal Sasakian horizons*, whenever their stated smoothness and positive transverse curvature hold. The flow construction requires no quotient by a dense orbit.

## 6. An explicit exotic horizon

Realize each copy of \(S^3\) as the unit quaternions with right circle multiplication by \(e^{i\tau}\). Take the product of the two Hopf fibrations over \(S^2\times S^2\), and divide the total space by the free circle action
\((a,b')\mapsto(ae^{i\tau},b'e^{-i\tau})\).
This gives a smooth principal circle bundle \(H\). Explicitly
\[
 [a,b']\longmapsto (aia^{-1},\,aj(b')^{-1})
\]
is a diffeomorphism onto \(S^2\times S^3\), with \(i,j\) the quaternionic units. Indeed it is invariant since \(e^{i\tau}j=je^{-i\tau}\), and given \((x,y)\) one chooses \(aia^{-1}=x\) and sets \(b'=y^{-1}aj\). Changing the lift changes only the orbit, and local smooth Hopf sections give smooth inverses. Such sections for the complex unit sphere in \(\mathbb C^2\) are obtained by making a nonzero component real and positive.

Write \(g_1,g_2\) for unit round two-sphere metrics and \(\operatorname{vol}_i\) for their area forms. The sum of the two Hopf connection forms descends, since it is invariant and annihilates the circle divided out. In the usual spherical coordinates a Hopf connection is \((d\psi_i+\cos\vartheta_i\,d\varphi_i)/2\), from the imaginary part of \(\bar z_1 dz_1+\bar z_2 dz_2\) on \((z_1,z_2)=(e^{i(\psi_i+\varphi_i)/2}\cos(\vartheta_i/2), e^{i(\psi_i-\varphi_i)/2}\sin(\vartheta_i/2))\). With \(\psi=\psi_1+\psi_2\) along the remaining circle, set
\[
 q=(g_1+g_2)/6,\quad
 \eta=\tfrac13\left(d\psi+\cos\vartheta_1\,d\varphi_1+\cos\vartheta_2\,d\varphi_2\right).
\]
The intrinsic period of \(\psi\) along a fibre is \(4\pi\). Thus \(\tfrac32\eta\) is the connection normalized to period \(2\pi\) and its curvature integrates to \(-2\pi\) on each sphere. The bundle class is primitive up to sign. This fixes the period by flux independently of conventions for the integer label. A free order-two fibre quotient also gives a smooth example with \(\psi\) of period \(2\pi\) and twice the Chern class.

The product base is Fano Kähler–Einstein, with each factor \(\mathbb{CP}^1\). We have \(\operatorname{Ric}(q)=6q,\ d\eta=2J,\ J=-(\operatorname{vol}_1+\operatorname{vol}_2)/6\), choosing the corresponding complex orientation on each sphere. Let \(m=6,\ R=1,\ \chi=1\). Then
\[
 B=1+5/r^6,\qquad V=1+r^2-7/r^4+5/r^6
 =\frac{(r^2-1)^2(r^4+3r^2+5)}{r^6},\qquad W=\frac{\sqrt{60}}{r^6+5}.
\]
Sections 3–5 apply directly to these link data and give
\[
 \gamma=q+6\eta^2,\qquad h=6\sqrt{10}\,\eta,\qquad F=24.
\]
In particular \(h^\sharp=3\sqrt{10}\,\partial_\psi\), \(k^2=60\), \((k^2+6\Lambda)/4=6\), and the coefficient of \((3\eta)^2\) in \(\gamma\) is \(2/3=(k^2+2\Lambda)/(2\cdot6^2)\). These are exactly the local tensors of equation (95) cited in Section 1, with the explicit bundle just constructed. The quotient option realizes the same local tensors with the other stated period. The product \(S^3\times S^2\) is not a spherical space form, since it is simply connected with nonzero second homology. Both the horizon and the end in the primitive example carry this topology.

**Relation to the seven-dimensional supergravity family.** The preceding seven-dimensional metric itself occurs in equations (4.10) and (4.14) of Bobev, David, Dimitrov and Hong. To identify it, denote their radial coordinate by \(x\), mass parameter by \(M_0\), and use their \(T^{1,1}\) link. Set the gauge coupling to one and take both charge parameters to zero by continuity. Put
\[
 a=\sqrt{5/12},\qquad \Xi=1-a^2=7/12,\qquad
 M_0=6\Xi^4,\qquad x^2+a^2=\Xi r^2.
\]
The neutral functions are
\[
 f_1=\Xi(x^2+a^2)^3+2M_0a^2,\quad
 2f_2=(1-a)(x^2+a^2)^3+2M_0a,\quad
 U=(x^2+a^2)^4+f_1-2M_0(x^2+a^2).
\]
Thus \(f_1=\Xi^4 r^6 B,\ U=\Xi^4 r^6 V,\ 2(1+a)f_2/f_1-1=W\). The radial coefficient becomes \(dr^2/V\) and the outermost double root has \(x^2=1/6\). Their discussion on page 23 allows causal pathologies for general parameters. The global Lorentzian argument in Sections 3–5 verifies a regular extremal branch and its prescribed horizon data. The inverse construction and the uniqueness arguments do not require the supergravity solution.

**Higher-dimensional examples.** For every \(n\ge2\) take \(n\) Hopf fibrations and divide their product by the kernel of multiplication \((S^1)^n\to S^1\). Local Hopf trivializations exhibit the result as a smooth circle bundle over \((\mathbb{CP}^1)^n\). Take \(q=\sum g_i/m\) and \(\eta=(4/m)\sum A_i\), where the \(A_i\) are the Hopf connections just used. The sum descends and \(d\eta=-(2/m)\sum\operatorname{vol}_i\), so the same normalized equations hold. For each \(l=2,\ldots,n\) define a map from the unit two-sphere by placing \(a\) in slot 1, \(aj\) in slot \(l\) and fixed points elsewhere, where \(x=aia^{-1}\) is the point on the two-sphere. This is well defined since \((ae^{i\tau})j=(aj)e^{-i\tau}\). Projection to the two varying factors gives \(x,-x\), so pullbacks from slots \(2,\ldots,n\) of the normalized area forms pair with these spheres by minus the identity matrix. Integration thus detects at least \(n-1\) independent real cohomology classes in degree two, excluding spherical space forms since a finite spherical cover would make all such forms exact by averaging primitives.

For example \(n=3,\ R=1,\ \chi=1\) gives a nine-dimensional exterior with \(\Lambda=-8\),
\[
 B=1+7/r^8,\quad V=1+r^2-9/r^6+7/r^8,\quad W=\frac{\sqrt{112}}{r^8+7},
 \qquad \gamma=q+8\eta^2,\quad h=8\sqrt{14}\,\eta,\quad F=48 .
\]

## 7. Radial rigidity with an independent lapse

We prove an additional assertion about the construction. Fix the normalized link \((H,q,\eta)\) as in Section 2, the scale \(R\), and \(\chi\ge0\). Consider (6) for \(1<r<+∞\) with **arbitrary** smooth radial \(G,V,B,W\) extending smoothly as functions to \(r=1\), with \(G,B>0\) there and throughout the exterior, \(V(1)=V'(1)=0\), and \(V>0\) outside. Suppose \(r^{m-1}\sqrt B\), the section volume up to a fixed factor, is unbounded at the end. Then any metric in this class satisfying \(\operatorname{Ric}(g)=\Lambda g\) with \(\Lambda=-m\chi/R^2\) is (3), (6), up to rescaling time, a constant angular velocity shift, and the choice of rotation sign. Neither analyticity nor a relation between \(G\) and \(B\) is assumed. This statement makes no uniqueness claim outside this radial class.

By (7) set \(j_0=r^{m+1}B^2W'/\mu\), so \(E=j_0^2/(2r^{2m}B^2)\). The sum of the first two orthonormal Ricci entries in (8) is zero and yields
\[
 (T/G)'=-\big((m-2)/r^2+\delta^2\big)/G<0.
\]
If \(T\le0\) anywhere including the horizon, it would be strictly negative farther out, contradicting unbounded volume since \(T=(\log(r^{m-1}\sqrt B))'\). Thus \(T>0\). Solving the same Ricci equation gives
\[
 M=\frac{D'+(m+1)D/r+2D^2}{T}.
\]
By (8), using the transverse equation and the difference of the fibre and transverse equations, set
\[
 S=\frac{m-2B}{r}+m\chi r,\qquad Q=\frac{m(B-1)}{r^2}-E .
\]
We get
\[
 B'=2BD,\qquad V'=S-\left(\frac{m-2}r+M\right)V,\qquad
 VD'=Q-(S+V/r)D. \tag{11}
\]

At the horizon the equations force \(S(1)=Q(1)=0\), hence \(B(1)=b,\ E(1)=mC\) and \(j_0^2=m^2P^2\). Write \(z=D(1)\). Differentiating the last identity in (11) gives
\[
 0=Q'(1)-S'(1)z
 =4b z^2+2m(b+2C-\chi)z+2mC(m-1)
 =4b(z+m-1)\left(z+\frac{mC}{2b}\right).
\]
Indeed \(S'(1)=2m\chi-4bz\) and \(E'(1)=mC(-2m-4z)\). Positivity of \(T(1)\) excludes \(z=-(m-1)\). Thus \(z=-mC/(2b)\), and \(V''(1)=2m(C+\chi)\).

Compare any solution to (3), writing \(\Delta\) for the difference and \(x=r-1\). If the jets of \(B\) differ, let \(l\ge2\) be the first differing order. For some \(a\ne0\), smooth Taylor expansions give
\[
 \Delta B=a x^l+O(x^{l+1}),\qquad
 \Delta D=\frac{la}{2b}x^{l-1}+O(x^l),\qquad
 \Delta M=O(x^{l-2}).
\]
Since \(V=O(x^2)\), subtracting the linear \(V\) equations in (11) gives \(\Delta V=O(x^{l+1})\) by an integrating factor. At order \(x^l\) in the last equation, the term \(V\Delta D'\) contributes \(\beta l(l-1)a/(2b)\), and moving \(S\Delta D\) to the left adds \(2\beta l a/(2b)\). On the right \(\Delta Q-z\Delta S\) contributes \((m+2mC/b+2z)a\). Hence
\[
 l(l+1)=\frac{2(1+2C)}{C+\chi}.
\]
For \(m\ge6,\ \chi\ge0\) we have \(C\ge2\), making the right side strictly less than 6, impossible. Thus \(\Delta B,\Delta D,\Delta V\) vanish to all orders.

It remains to exclude smooth differences invisible to Taylor series. Put \(Y=(\Delta B/x,\Delta D,\Delta V/x)\). Near \(x=0^+\), (11), \(S=O(x)\), bounded \(D'\), and \(V\ge c x^2\) for some \(c>0\) give
\[
 |\Delta D'|\le K_1\big(|\Delta B|+x|\Delta D|+|\Delta V|\big)/x^2 .
\]
To estimate \(\Delta V'\), replace \(VD'\) inside \(VM\) by the right side of (11). This expresses \(V'\) as a smooth function of \(r,B,D,V\) near the joint initial values since \(T>0\). Together with \(B'=2BD\) this gives \(|Y'|\le K_2 |Y|/x\) for a fixed \(K_2>0\). For \(0<e<x\) small, integration gives \(|Y(x)|\le |Y(e)|(x/e)^{K_2}\). Flatness makes this zero on letting \(e\) decrease to zero. Ordinary local uniqueness for the smooth system away from \(V=0\), using \(T>0\), now extends equality of \(B,D,V\) to the entire exterior.

The expression for \(M\) forces \(M=0\), so \(\mu\) is a positive constant absorbed by rescaling \(t\). Equation (7) recovers \(W\) up to the sign of \(j_0\) and an additive constant removed by the global flow \(\Phi_s\) with \(s\) linear in time. The sign is fixed by the prescribed orientation of the horizon data. This proves the rigidity assertion. \(\square\)

## 8. Independent deformations of the base factors

In the product examples one can **deduce** agreement of the sphere radii away from the horizon. More generally write \(q=\sum_{i=1}^N q_i\) as a transverse product with \(\operatorname{Ric}(q_i)=m q_i\), \(d_i=\dim q_i\), and \(d\eta=2\sum J_i\). Assume the pullbacks of the factor metrics are global. Take
\[
 R^{-2}g=-U(x)\,dv^2+2\,dv\,dx+\sum_i r_i(x)^2 q_i+
          f(x)^2(\eta-W(x)\,dv)^2 . \tag{12}
\]
The range is \(0\le x<x_{\rm end}\). The coefficients are smooth, \(f,r_i>0\), \(U(0)=U'(0)=0\), \(U>0\) in the exterior, \(r_i(0)=1\), \(f(0)^2=b\), and the volume factor \(f\prod r_i^{d_i}\) is unbounded towards the end. We prescribe no derivatives of the radii, no radial coordinate defined by their size and no equality of any two radii away from zero.

**Theorem.** Under these assumptions, every extension of the indicated form satisfying \(\operatorname{Ric}(g)=\Lambda g\) with \(\Lambda=-m\chi/R^2\) is the one in Section 3 up to the coordinate freedoms of Section 7. In particular it has the regular end proved in Section 4. For the examples over products of two-spheres, (12) allows all invariant metric coefficients in a stationary Gaussian null chart with the natural sphere rotations lifted to the Hopf bundles and the residual fibre circle. Indeed the isotropy rotates the horizontal two-planes independently, since a compensating fibre rotation fixes the chosen point. There are no invariant horizontal one-forms or cross terms between those planes. The only remaining angular one-form is a multiple of \(\eta\), and completing the square gives (12). The theorem concerns the indicated chart extending through the exterior with the stated orbit structure.

**Proof.** Use primes for \(x\)-derivatives. Write \(h_i=(\log r_i)'\), \(z=(\log f)'\), \(T_x=z+\sum d_i h_i\) and \(E_x=f^2(W')^2/2\). Off the horizon use the time shift \(dv=dt+dx/U\) and the angular shift by the flow with parameter \(\int W\,dx/U\). The radial line element becomes \(dx^2/U\). The calculation of (8) with separate factors gives
\[
\begin{aligned}
 T_x'&=-z^2-\sum_i d_i h_i^2,\\
 (U''+T_x U')/2-E_x&=m\chi,\\
 U h_i'+(U'+U T_x)h_i&=m/r_i^2-2f^2/r_i^4+m\chi,\\
 U z'+(U'+U T_x)z&=f^2\sum_i d_i/r_i^4-E_x+m\chi.
\end{aligned} \tag{13}
\]
For details, in the proper radial variable \(du=dx/\sqrt U\) the logarithmic rates of the time factor, the base factors and the fibre length are \(U'/(2\sqrt U),\sqrt U h_i,\sqrt U z\), respectively. For a base direction the radial contribution is minus the derivative in \(u\) of its rate minus the product of that rate with the sum of all rates counted with dimensions. This follows by replacing the two Christoffel symbols involving \(q\) in Section 3 by the corresponding pair for each \(q_i\) and including the Hessian of \(f\) from (1). The time contribution has the opposite sign. The radial Ricci entry is minus the sum of the derivatives and squares of the rates, plus the electric term \(E_x\). Its sum with the time entry gives the first equation in (13) after division by \(U\). The magnetic contractions in (1) give \(-2f^2/r_i^4\) horizontally and \(f^2\sum d_i/r_i^4\) vertically.

Since \(T_x\) is the logarithmic volume derivative, unbounded volume and the first equation give \(T_x>0\) everywhere. The last and second equations at zero give \(E_x(0)=mC\) and \(U''(0)/2=m(C+\chi)=\beta\). For two factors set \(w=\log r_i-\log r_j\). Subtracting their equations gives
\[
 U w''+(U'+U T_x)w'=L(x)w,
 \qquad L(0)=-2m+8b=2m(1+2\chi).
\]
Here \(L\) is smooth even at coincidences, by integrating the derivative of \(s\mapsto m e^{-2s}-2f^2e^{-4s}\) along the segment of log radii. If the first nonzero Taylor term of \(w\) has order \(l\ge1\), then \(\beta l(l+1)=L(0)\). This is impossible because \(C+\chi\ge 2+4\chi\) and hence \(L(0)\le\beta\). For a flat difference, the vector \((w,xw')\) is flat and satisfies the same norm derivative estimate as in Section 7, since \(U/x^2\) is bounded away from zero and \(U'/x\) is bounded. The integration argument there gives zero, and regular linear uniqueness propagates equality throughout the interval. Thus every factor has a common radius \(r\).

Let \(h=(\log r)'(0)\). Differentiating the third equation at zero gives
\[
 2\beta h=(-2m+8b)h-4bz(0),\qquad
 T_x(0)=\left(m-1-\frac{mC}{2b}\right)h .
\]
The factor is positive, so \(r'(0)>0\). On the maximal initial interval where \(r'>0\), use \(r\) as coordinate. This gives (6) with \(G=1/r'\), \(V=U(r')^2\), \(B=f^2/r^2\). The logarithmic volume derivative with respect to \(r\) is \(T_x/r'>0\). Section 7 uses unbounded volume only to infer this positivity. Its local argument and continuation therefore apply on the interval, yielding (3) and \(G\sqrt B=\mu\) constant after accounting for the time normalization. Hence \(r'=\sqrt{1+C r^{-m}}/\mu\), which is bounded above and bounded away from zero. No interior endpoint of the interval is possible. The volume hypothesis then forces unbounded \(r\) and the whole exterior follows. \(\square\)

