-- Grounded in puncher-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def puncher_lensUnitCostWei : Nat := 100000
def puncher_lensMaxCap : Nat := 10000
def puncher_lensDecimals : Nat := 18
inductive PuncherLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
