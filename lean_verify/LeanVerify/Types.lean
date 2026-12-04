-- Grounded in guilder (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def guilderUnitCostWei : Nat := 1
def guilderMaxCap : Nat := 10000
def guilderDecimals : Nat := 9
inductive GuilderErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
