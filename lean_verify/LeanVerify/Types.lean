-- Grounded in inferx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inferxUnitCostWei : Nat := 100000
def inferxMaxCap : Nat := 10000
def inferxDecimals : Nat := 18
inductive InferxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
