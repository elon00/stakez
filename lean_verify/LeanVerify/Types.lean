-- Grounded in stakez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakezUnitCostWei : Nat := 1
def stakezMaxCap : Nat := 10000
def stakezDecimals : Nat := 9
inductive StakezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
