-- Grounded in markk (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def markkUnitCostWei : Nat := 1
def markkMaxCap : Nat := 10000
def markkDecimals : Nat := 9
inductive MarkkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
