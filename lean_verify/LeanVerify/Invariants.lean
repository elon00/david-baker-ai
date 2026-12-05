import LeanVerify.Transitions
namespace LeanVerify
def david_baker_aiCurvePrice (supply : Nat) : Nat :=
  david_baker_aiInitialPrice + david_baker_aiSlope * supply
end LeanVerify
