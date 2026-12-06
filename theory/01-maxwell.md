# Maxwell equations in spatial differential forms

Let M be oriented Euclidean three-space with its Euclidean metric. A smooth k-form is a smooth section of the kth exterior power of the cotangent bundle. At each point it is an alternating k-linear map on tangent vectors. The exterior derivative maps k-forms to (k+1)-forms and satisfies d²=0. In Cartesian coordinates it differentiates coefficient functions and wedges their derivatives with the coordinate basis forms. The Hodge star is defined by the metric and orientation through α ∧ ⋆β = ⟨α,β⟩ vol.

Treat time as a parameter. E and H are 1-forms, B, D and J are 2-forms, and ρ is a 3-form. On oriented Euclidean space we identify twisted forms using the chosen orientation.

$$
dD=\rho,\quad dB=0,\quad dE=-\partial_t B,\quad dH=J+\partial_t D.
$$

For linear isotropic media, D=ε⋆E and B=μ⋆H. Applying d to the last Maxwell equation gives charge conservation, dJ+∂ₜρ=0. Integration over a fixed volume and Stokes' theorem yield the balance of charge and outward current.

## Magnetostatics

For steady currents, dH=J. On a contractible domain, dB=0 implies B=dA by the Poincaré lemma, with A a 1-form. Hence

$$
d(\mu^{-1}\star dA)=J.
$$

The potential has gauge freedom A → A+dφ. In our translationally invariant experiment we choose A=a(x,y) dz. Then J=j(x,y) dx∧dy and B=dA. The Euclidean Hodge star gives H=μ⁻¹(a_y dx−a_x dy), hence −div(μ⁻¹ grad a)=j. This is a scalar reduction, not a general 3D vector-potential solver.

For a test function v vanishing on the boundary, integration by parts gives

$$
\int_\Omega \mu^{-1}\nabla v\cdot\nabla a\,dS=\int_\Omega vj\,dS.
$$

This is the weak equation implemented in the first experiment. Dirichlet data fix the scalar potential offset. The finite element approximation uses continuous piecewise linear functions. Later experiments will use edge elements for general 3D fields.
