import LeanVerify.Correctness
namespace LeanVerify
def mars_orbital_relayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mars_orbital_relayMint mars_orbital_relayInit 2 (2 * mars_orbital_relayUnitCostWei)).isSome = true := by decide
example : mars_orbital_relayMint { mars_orbital_relayInit with locked := 2 } 1 mars_orbital_relayUnitCostWei = none := by decide
example : mars_orbital_relayAcceptOwner mars_orbital_relayInit 0 = none := by decide
end LeanVerify
