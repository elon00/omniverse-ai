import LeanVerify.Correctness
namespace LeanVerify
def omniverse_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omniverse_aiMint omniverse_aiInit 2 (2 * omniverse_aiUnitCostWei)).isSome = true := by decide
example : omniverse_aiMint { omniverse_aiInit with locked := 2 } 1 omniverse_aiUnitCostWei = none := by decide
example : omniverse_aiAcceptOwner omniverse_aiInit 0 = none := by decide
end LeanVerify
