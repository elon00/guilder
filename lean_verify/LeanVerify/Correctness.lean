import LeanVerify.Security
namespace LeanVerify
theorem guilder_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : guilderMint st amt val = some st') :
    st'.totalSupply <= guilderMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold guilderMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem guilder_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : guilderMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold guilderMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
