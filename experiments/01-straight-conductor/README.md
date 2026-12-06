# Experiment 01 — magnetic field of a straight conductor

A circular conductor of radius a=1 mm carries 1 A along +z with uniform current density. Both materials have vacuum permeability. The computational domain is a disk of radius R=20 mm, with a zero axial vector potential on its outer circle. This boundary is compatible with the exact radially symmetric solution. The model is a 2D cross section of an infinitely long conductor; no end effects, return conductor or AC skin effect are included.

By Stokes' theorem, the circulation of H around a concentric circle equals the current through its disk. Rotational symmetry gives

$$
B_\theta(r)=\begin{cases}
\mu_0 I r/(2\pi a^2),&r\le a,\\
\mu_0 I/(2\pi r),&r>a.
\end{cases}
$$

With A=a_z(r) dz, Bθ=−a_z'(r). Integration with a_z(R)=0 gives outside the wire a_z(r)=μ₀I ln(R/r)/(2π); inside, add μ₀I(1−r²/a²)/(4π) to a_z(a).

| Radius | Expected B magnitude |
|---|---:|
| 0.5 mm | 100 µT |
| 1 mm | 200 µT |
| 5 mm | 40 µT |
| 10 mm | 20 µT |

## Run on Ubuntu

Install gmsh and getdp using your package manager, then from this directory:

~~~sh
gmsh --version
getdp -version
gmsh model.geo -2 -o model.msh
getdp model.pro -msh model.msh -solve Solve -pos Export
gmsh Bmag.pos
cat sample.txt
~~~

Inspect physical groups in Gmsh before solving. The sample at 5 mm should approach 4e-5 T as the mesh is refined. Reduce both mesh sizes by a factor of two, rerun and record the sample and relative error |B_FE−4e-5|/4e-5. Piecewise linear potential produces elementwise constant magnetic field; point sampling near an element boundary can vary. Do not claim convergence until measured.

Status: input files prepared but not yet executed against installed Gmsh/GetDP. Expected values are analytical, not simulation results.
