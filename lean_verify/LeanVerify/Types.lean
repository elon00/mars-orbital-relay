-- Grounded in mars-orbital-relay (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def mars_orbital_relayUnitCostWei : Nat := 100000
def mars_orbital_relayMaxCap : Nat := 10000
def mars_orbital_relayDecimals : Nat := 18
inductive MarsOrbitalRelayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
