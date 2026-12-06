import LeanVerify.Correctness
namespace LeanVerify
def ceratodus_dual_runtimeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ceratodus_dual_runtimeMint ceratodus_dual_runtimeInit 2 (2 * ceratodus_dual_runtimeUnitCostWei)).isSome = true := by decide
example : ceratodus_dual_runtimeMint { ceratodus_dual_runtimeInit with locked := 2 } 1 ceratodus_dual_runtimeUnitCostWei = none := by decide
example : ceratodus_dual_runtimeAcceptOwner ceratodus_dual_runtimeInit 0 = none := by decide
end LeanVerify
