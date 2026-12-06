import LeanVerify.Security
namespace LeanVerify
theorem mars_orbital_relay_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : mars_orbital_relayMint st amt val = some st') :
    st'.totalSupply <= mars_orbital_relayMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold mars_orbital_relayMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem mars_orbital_relay_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : mars_orbital_relayMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold mars_orbital_relayMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
