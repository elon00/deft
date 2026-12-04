import LeanVerify.Security
namespace LeanVerify
theorem deft_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : deftMint st amt val = some st') :
    st'.totalSupply <= deftMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold deftMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem deft_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : deftMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold deftMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
