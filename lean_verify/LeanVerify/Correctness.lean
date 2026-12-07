import LeanVerify.Security
namespace LeanVerify
theorem ur_universal_cobot_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ur_universal_cobotMint st amt val = some st') :
    st'.totalSupply <= ur_universal_cobotMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ur_universal_cobotMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ur_universal_cobot_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ur_universal_cobotMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ur_universal_cobotMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
