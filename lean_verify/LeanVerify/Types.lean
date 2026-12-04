-- Grounded in scout (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def scoutUnitCostWei : Nat := 1
def scoutMaxCap : Nat := 10000
def scoutDecimals : Nat := 9
inductive ScoutErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
