import LeanVerify.Invariants
namespace LeanVerify
theorem guilder_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : guilderMint st amt val = none := by
  simp [guilderMint, hLock]

theorem guilder_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * guilderUnitCostWei) : guilderMint st amt val = none := by
  unfold guilderMint
  simp [Nat.not_le_of_lt hUnder]

theorem guilder_zero_owner_rejected (st : ContractState) :
    guilderAcceptOwner st 0 = none := by
  simp [guilderAcceptOwner]
end LeanVerify
