import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_perpetuals_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_perpetuals_aiMint st amt val = none := by
  simp [hashkey_perpetuals_aiMint, hLock]

theorem hashkey_perpetuals_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_perpetuals_aiUnitCostWei) : hashkey_perpetuals_aiMint st amt val = none := by
  unfold hashkey_perpetuals_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_perpetuals_ai_zero_owner_rejected (st : ContractState) :
    hashkey_perpetuals_aiAcceptOwner st 0 = none := by
  simp [hashkey_perpetuals_aiAcceptOwner]
end LeanVerify
