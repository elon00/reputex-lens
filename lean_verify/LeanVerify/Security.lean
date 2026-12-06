import LeanVerify.Invariants
namespace LeanVerify
theorem reputex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : reputex_lensMint st amt val = none := by
  simp [reputex_lensMint, hLock]

theorem reputex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * reputex_lensUnitCostWei) : reputex_lensMint st amt val = none := by
  unfold reputex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem reputex_lens_zero_owner_rejected (st : ContractState) :
    reputex_lensAcceptOwner st 0 = none := by
  simp [reputex_lensAcceptOwner]
end LeanVerify
