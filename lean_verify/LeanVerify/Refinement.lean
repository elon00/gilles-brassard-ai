import LeanVerify.Correctness
namespace LeanVerify
def gilles_brassard_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (gilles_brassard_aiDisburse gilles_brassard_aiInitReserve 7 200).isSome = true := by decide
example : gilles_brassard_aiDisburse gilles_brassard_aiInitReserve 9 200 = none := by decide
example : gilles_brassard_aiDisburse gilles_brassard_aiInitReserve 7 600 = none := by decide
end LeanVerify
