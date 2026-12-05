-- Grounded in celest-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def celest_lensUnitCostWei : Nat := 100000
def celest_lensMaxCap : Nat := 10000
def celest_lensDecimals : Nat := 18
inductive CelestLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
