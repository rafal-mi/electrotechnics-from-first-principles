Group {
 Copper = Region[1]; Air = Region[2]; Outer = Region[3];
 Domain = Region[{Copper, Air}];
}
Function {
 nu[Domain] = 1/(4*Pi*1e-7);
 j[Copper] = 1/(Pi*1e-6);
}
Constraint {
 { Name Boundary; Type Assign; Case { { Region Outer; Value 0.; } } }
}
Jacobian {
 { Name JVol; Case { { Region All; Jacobian Vol; } } }
}
Integration {
 { Name Int; Case { { Type Gauss; Case { { GeoElement Triangle; NumberOfPoints 4; } } } } }
}
FunctionSpace {
 { Name Hgrad; Type Form0;
 BasisFunction {
  { Name sn; NameOfCoef an; Function BF_Node; Support Domain; Entity NodesOf[All]; }
 }
 Constraint { { NameOfCoef an; EntityType NodesOf; NameOfConstraint Boundary; } }
 }
}
Formulation {
 { Name Magnetostatics; Type FemEquation;
 Quantity { { Name a; Type Local; NameOfSpace Hgrad; } }
 Equation {
  Galerkin { [ nu[] * Dof{d a}, {d a} ]; In Domain; Jacobian JVol; Integration Int; }
  Galerkin { [ -j[], {a} ]; In Copper; Jacobian JVol; Integration Int; }
 }
 }
}
Resolution {
 { Name Solve;
 System { { Name Sys; NameOfFormulation Magnetostatics; } }
 Operation { Generate[Sys]; Solve[Sys]; SaveSolution[Sys]; }
 }
}
PostProcessing {
 { Name Fields; NameOfFormulation Magnetostatics;
 Quantity {
  { Name A; Value { Local { [ {a} ]; In Domain; Jacobian JVol; } } }
  { Name Bmag; Value { Local { [ Norm[{d a}] ]; In Domain; Jacobian JVol; } } }
 }
 }
}
PostOperation {
 { Name Export; NameOfPostProcessing Fields;
 Operation {
  Print[A, OnElementsOf Domain, File "A.pos"];
  Print[Bmag, OnElementsOf Domain, File "Bmag.pos"];
  Print[Bmag, OnPoint {0.005,0,0}, File "sample.txt", Format Table];
 }
 }
}
