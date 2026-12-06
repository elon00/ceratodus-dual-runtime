import LeanVerify.Invariants
namespace LeanVerify
theorem ceratodus_dual_runtime_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ceratodus_dual_runtimeMint st amt val = none := by
  simp [ceratodus_dual_runtimeMint, hLock]

theorem ceratodus_dual_runtime_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ceratodus_dual_runtimeUnitCostWei) : ceratodus_dual_runtimeMint st amt val = none := by
  unfold ceratodus_dual_runtimeMint
  simp [Nat.not_le_of_lt hUnder]

theorem ceratodus_dual_runtime_zero_owner_rejected (st : ContractState) :
    ceratodus_dual_runtimeAcceptOwner st 0 = none := by
  simp [ceratodus_dual_runtimeAcceptOwner]
end LeanVerify
