import LeanVerify.Transitions
namespace LeanVerify
def gilles_brassard_aiCurvePrice (supply : Nat) : Nat :=
  gilles_brassard_aiInitialPrice + gilles_brassard_aiSlope * supply
end LeanVerify
