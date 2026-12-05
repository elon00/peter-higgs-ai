import LeanVerify.Transitions
namespace LeanVerify
def peter_higgs_aiCurvePrice (supply : Nat) : Nat :=
  peter_higgs_aiInitialPrice + peter_higgs_aiSlope * supply
end LeanVerify
