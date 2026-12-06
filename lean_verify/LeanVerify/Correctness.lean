import LeanVerify.Security
namespace LeanVerify
theorem ceratodus_dual_runtime_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ceratodus_dual_runtimeMint st amt val = some st') :
    st'.totalSupply <= ceratodus_dual_runtimeMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ceratodus_dual_runtimeMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ceratodus_dual_runtime_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ceratodus_dual_runtimeMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ceratodus_dual_runtimeMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
