import LeanVerify.Correctness
namespace LeanVerify
def peter_higgs_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (peter_higgs_aiDisburse peter_higgs_aiInitReserve 7 200).isSome = true := by decide
example : peter_higgs_aiDisburse peter_higgs_aiInitReserve 9 200 = none := by decide
example : peter_higgs_aiDisburse peter_higgs_aiInitReserve 7 600 = none := by decide
end LeanVerify
