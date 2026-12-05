import LeanVerify.Correctness
namespace LeanVerify
def david_baker_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (david_baker_aiDisburse david_baker_aiInitReserve 7 200).isSome = true := by decide
example : david_baker_aiDisburse david_baker_aiInitReserve 9 200 = none := by decide
example : david_baker_aiDisburse david_baker_aiInitReserve 7 600 = none := by decide
end LeanVerify
