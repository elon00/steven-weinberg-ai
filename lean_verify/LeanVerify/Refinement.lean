import LeanVerify.Correctness
namespace LeanVerify
def steven_weinberg_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (steven_weinberg_aiDisburse steven_weinberg_aiInitReserve 7 200).isSome = true := by decide
example : steven_weinberg_aiDisburse steven_weinberg_aiInitReserve 9 200 = none := by decide
example : steven_weinberg_aiDisburse steven_weinberg_aiInitReserve 7 600 = none := by decide
end LeanVerify
