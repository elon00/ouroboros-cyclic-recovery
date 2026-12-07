-- Grounded in ouroboros-cyclic-recovery (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ouroboros_cyclic_recoveryUnitCostWei : Nat := 100000
def ouroboros_cyclic_recoveryMaxCap : Nat := 10000
def ouroboros_cyclic_recoveryDecimals : Nat := 18
inductive OuroborosCyclicRecoveryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
