import LeanVerify.State
namespace LeanVerify
def ceratodus_dual_runtimeMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * ceratodus_dual_runtimeUnitCostWei then none
  else if st.totalSupply + amount > ceratodus_dual_runtimeMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def ceratodus_dual_runtimeAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
