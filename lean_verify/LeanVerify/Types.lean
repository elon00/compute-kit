-- Grounded in compute-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compute_kitUnitCostWei : Nat := 100000
def compute_kitMaxCap : Nat := 10000
def compute_kitDecimals : Nat := 18
inductive ComputeKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
