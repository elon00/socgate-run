-- Grounded in socgate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def socgate_runUnitCostWei : Nat := 100000
def socgate_runMaxCap : Nat := 10000
def socgate_runDecimals : Nat := 18
inductive SocgateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
