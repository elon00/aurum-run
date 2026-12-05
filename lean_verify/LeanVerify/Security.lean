import LeanVerify.Invariants
namespace LeanVerify
theorem aurum_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aurum_runMint st amt val = none := by
  simp [aurum_runMint, hLock]

theorem aurum_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aurum_runUnitCostWei) : aurum_runMint st amt val = none := by
  unfold aurum_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem aurum_run_zero_owner_rejected (st : ContractState) :
    aurum_runAcceptOwner st 0 = none := by
  simp [aurum_runAcceptOwner]
end LeanVerify
