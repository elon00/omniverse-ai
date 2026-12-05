import LeanVerify.Invariants
namespace LeanVerify
theorem omniverse_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : omniverse_aiMint st amt val = none := by
  simp [omniverse_aiMint, hLock]

theorem omniverse_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * omniverse_aiUnitCostWei) : omniverse_aiMint st amt val = none := by
  unfold omniverse_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem omniverse_ai_zero_owner_rejected (st : ContractState) :
    omniverse_aiAcceptOwner st 0 = none := by
  simp [omniverse_aiAcceptOwner]
end LeanVerify
