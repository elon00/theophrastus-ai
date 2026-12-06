import LeanVerify.Correctness
namespace LeanVerify
def theophrastus_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (theophrastus_aiDisburse theophrastus_aiInitReserve 7 200).isSome = true := by decide
example : theophrastus_aiDisburse theophrastus_aiInitReserve 9 200 = none := by decide
example : theophrastus_aiDisburse theophrastus_aiInitReserve 7 600 = none := by decide
end LeanVerify
