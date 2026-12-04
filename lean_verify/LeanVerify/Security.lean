import LeanVerify.Invariants
namespace LeanVerify
theorem pathx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pathxMint st amt val = none := by
  simp [pathxMint, hLock]

theorem pathx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pathxUnitCostWei) : pathxMint st amt val = none := by
  unfold pathxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pathx_zero_owner_rejected (st : ContractState) :
    pathxAcceptOwner st 0 = none := by
  simp [pathxAcceptOwner]
end LeanVerify
