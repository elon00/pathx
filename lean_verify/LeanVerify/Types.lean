-- Grounded in pathx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pathxUnitCostWei : Nat := 1
def pathxMaxCap : Nat := 10000
def pathxDecimals : Nat := 9
inductive PathxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
