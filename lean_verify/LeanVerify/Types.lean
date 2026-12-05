-- Grounded in genpack-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def genpack_lensUnitCostWei : Nat := 100000
def genpack_lensMaxCap : Nat := 10000
def genpack_lensDecimals : Nat := 18
inductive GenpackLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
