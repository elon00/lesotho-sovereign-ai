import LeanVerify.Correctness
namespace LeanVerify
def lesotho_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (lesotho_sovereign_aiExecute lesotho_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : lesotho_sovereign_aiExecute lesotho_sovereign_aiInitNode 101 5 false = none := by decide
example : lesotho_sovereign_aiExecute { lesotho_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
