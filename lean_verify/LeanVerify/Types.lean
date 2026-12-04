-- Grounded in deft (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def deftUnitCostWei : Nat := 1
def deftMaxCap : Nat := 10000
def deftDecimals : Nat := 9
inductive DeftErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
