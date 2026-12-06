-- Grounded in ur-universal-cobot (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ur_universal_cobotUnitCostWei : Nat := 100000
def ur_universal_cobotMaxCap : Nat := 10000
def ur_universal_cobotDecimals : Nat := 18
inductive UrUniversalCobotErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
