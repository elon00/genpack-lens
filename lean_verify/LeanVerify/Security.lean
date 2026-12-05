import LeanVerify.Invariants
namespace LeanVerify
theorem genpack_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : genpack_lensMint st amt val = none := by
  simp [genpack_lensMint, hLock]

theorem genpack_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * genpack_lensUnitCostWei) : genpack_lensMint st amt val = none := by
  unfold genpack_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem genpack_lens_zero_owner_rejected (st : ContractState) :
    genpack_lensAcceptOwner st 0 = none := by
  simp [genpack_lensAcceptOwner]
end LeanVerify
