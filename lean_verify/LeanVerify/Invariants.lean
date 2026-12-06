import LeanVerify.Transitions
namespace LeanVerify
def theophrastus_aiCurvePrice (supply : Nat) : Nat :=
  theophrastus_aiInitialPrice + theophrastus_aiSlope * supply
end LeanVerify
