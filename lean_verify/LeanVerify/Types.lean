-- Grounded in wire (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wireUnitCostWei : Nat := 1
def wireMaxCap : Nat := 10000
def wireDecimals : Nat := 9
inductive WireErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
