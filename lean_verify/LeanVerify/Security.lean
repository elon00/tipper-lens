import LeanVerify.Invariants
namespace LeanVerify
theorem tipper_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tipper_lensMint st amt val = none := by
  simp [tipper_lensMint, hLock]

theorem tipper_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tipper_lensUnitCostWei) : tipper_lensMint st amt val = none := by
  unfold tipper_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem tipper_lens_zero_owner_rejected (st : ContractState) :
    tipper_lensAcceptOwner st 0 = none := by
  simp [tipper_lensAcceptOwner]
end LeanVerify
