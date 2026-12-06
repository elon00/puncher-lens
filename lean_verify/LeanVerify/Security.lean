import LeanVerify.Invariants
namespace LeanVerify
theorem puncher_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : puncher_lensMint st amt val = none := by
  simp [puncher_lensMint, hLock]

theorem puncher_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * puncher_lensUnitCostWei) : puncher_lensMint st amt val = none := by
  unfold puncher_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem puncher_lens_zero_owner_rejected (st : ContractState) :
    puncher_lensAcceptOwner st 0 = none := by
  simp [puncher_lensAcceptOwner]
end LeanVerify
