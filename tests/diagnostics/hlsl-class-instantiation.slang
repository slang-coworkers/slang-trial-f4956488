//DIAGNOSTIC_TEST:SIMPLE_EX(diag=CHECK):-lang hlsl tests/diagnostics/hlsl-class-instantiation.slang -target spirv -no-codegen

// An HLSL `class` declares a value type, like `struct`, so a global class
// instance participates in type layout like a struct instance. Earlier the
// class node crashed or was rejected here ("class types are not supported in
// type layout"); instantiating an HLSL class must now check cleanly.
// The file path is passed explicitly so that `-lang hlsl` precedes it and the
// unit is parsed as HLSL.

class X { int a; };
uniform X x;
