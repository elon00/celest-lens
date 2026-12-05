import LeanVerify.Invariants
namespace LeanVerify
theorem celest_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : celest_lensMint st amt val = none := by
  simp [celest_lensMint, hLock]

theorem celest_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * celest_lensUnitCostWei) : celest_lensMint st amt val = none := by
  unfold celest_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem celest_lens_zero_owner_rejected (st : ContractState) :
    celest_lensAcceptOwner st 0 = none := by
  simp [celest_lensAcceptOwner]
end LeanVerify
