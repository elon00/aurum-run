-- Grounded in aurum-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aurum_runUnitCostWei : Nat := 100000
def aurum_runMaxCap : Nat := 10000
def aurum_runDecimals : Nat := 18
inductive AurumRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
