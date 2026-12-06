import LeanVerify.Security
namespace LeanVerify
theorem siren_honeypot_detector_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : siren_honeypot_detectorMint st amt val = some st') :
    st'.totalSupply <= siren_honeypot_detectorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold siren_honeypot_detectorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem siren_honeypot_detector_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : siren_honeypot_detectorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold siren_honeypot_detectorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
