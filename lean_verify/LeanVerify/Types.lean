-- Grounded in reputex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reputex_lensUnitCostWei : Nat := 100000
def reputex_lensMaxCap : Nat := 10000
def reputex_lensDecimals : Nat := 18
inductive ReputexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
