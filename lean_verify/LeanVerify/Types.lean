-- Grounded in fixx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fixxUnitCostWei : Nat := 1
def fixxMaxCap : Nat := 10000
def fixxDecimals : Nat := 9
inductive FixxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
