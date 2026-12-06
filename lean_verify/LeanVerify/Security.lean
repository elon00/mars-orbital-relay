import LeanVerify.Invariants
namespace LeanVerify
theorem mars_orbital_relay_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mars_orbital_relayMint st amt val = none := by
  simp [mars_orbital_relayMint, hLock]

theorem mars_orbital_relay_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mars_orbital_relayUnitCostWei) : mars_orbital_relayMint st amt val = none := by
  unfold mars_orbital_relayMint
  simp [Nat.not_le_of_lt hUnder]

theorem mars_orbital_relay_zero_owner_rejected (st : ContractState) :
    mars_orbital_relayAcceptOwner st 0 = none := by
  simp [mars_orbital_relayAcceptOwner]
end LeanVerify
