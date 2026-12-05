import LeanVerify.Transitions
namespace LeanVerify
def barbara_mcclintock_aiCurvePrice (supply : Nat) : Nat :=
  barbara_mcclintock_aiInitialPrice + barbara_mcclintock_aiSlope * supply
end LeanVerify
