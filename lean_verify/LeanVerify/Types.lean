-- Grounded in syndic (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def syndicUnitCostWei : Nat := 1
def syndicMaxCap : Nat := 10000
def syndicDecimals : Nat := 9
inductive SyndicErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
