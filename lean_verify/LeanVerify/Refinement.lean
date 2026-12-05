import LeanVerify.Correctness
namespace LeanVerify
def hashkey_perpetuals_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_perpetuals_aiMint hashkey_perpetuals_aiInit 2 (2 * hashkey_perpetuals_aiUnitCostWei)).isSome = true := by decide
example : hashkey_perpetuals_aiMint { hashkey_perpetuals_aiInit with locked := 2 } 1 hashkey_perpetuals_aiUnitCostWei = none := by decide
example : hashkey_perpetuals_aiAcceptOwner hashkey_perpetuals_aiInit 0 = none := by decide
end LeanVerify
