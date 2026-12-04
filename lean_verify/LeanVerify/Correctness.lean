import LeanVerify.Security
namespace LeanVerify
theorem pathx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : pathxMint st amt val = some st') :
    st'.totalSupply <= pathxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold pathxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem pathx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : pathxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold pathxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
