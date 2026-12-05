import LeanVerify.Correctness
namespace LeanVerify
def barbara_mcclintock_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (barbara_mcclintock_aiDisburse barbara_mcclintock_aiInitReserve 7 200).isSome = true := by decide
example : barbara_mcclintock_aiDisburse barbara_mcclintock_aiInitReserve 9 200 = none := by decide
example : barbara_mcclintock_aiDisburse barbara_mcclintock_aiInitReserve 7 600 = none := by decide
end LeanVerify
