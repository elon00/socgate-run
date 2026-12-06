import LeanVerify.Invariants
namespace LeanVerify
theorem socgate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : socgate_runMint st amt val = none := by
  simp [socgate_runMint, hLock]

theorem socgate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * socgate_runUnitCostWei) : socgate_runMint st amt val = none := by
  unfold socgate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem socgate_run_zero_owner_rejected (st : ContractState) :
    socgate_runAcceptOwner st 0 = none := by
  simp [socgate_runAcceptOwner]
end LeanVerify
