// SI units; cross section of infinitely long conductor
SetFactory("OpenCASCADE");
a = 0.001;
R = 0.02;
Disk(1) = {0,0,0,a,a};
Disk(2) = {0,0,0,R,R};
BooleanDifference(3) = { Surface{2}; Delete; }{ Surface{1}; };
Coherence;
Physical Surface("Copper", 1) = {1};
Physical Surface("Air", 2) = {3};
outer[] = Curve In BoundingBox{-R-1e-7,-R-1e-7,-1e-7,R+1e-7,R+1e-7,1e-7};
// Select outer circle by excluding the inner circle using its bounding box.
inner[] = Curve In BoundingBox{-a-1e-7,-a-1e-7,-1e-7,a+1e-7,a+1e-7,1e-7};
outer[] -= inner[];
Physical Curve("Outer", 3) = {outer[]};
Mesh.MeshSizeMin = a/8;
Mesh.MeshSizeMax = a/2;
Mesh.MshFileVersion = 2.2;
