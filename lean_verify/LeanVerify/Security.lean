import LeanVerify.Invariants
namespace LeanVerify
theorem markk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : markkMint st amt val = none := by
  simp [markkMint, hLock]

theorem markk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * markkUnitCostWei) : markkMint st amt val = none := by
  unfold markkMint
  simp [Nat.not_le_of_lt hUnder]

theorem markk_zero_owner_rejected (st : ContractState) :
    markkAcceptOwner st 0 = none := by
  simp [markkAcceptOwner]
end LeanVerify
