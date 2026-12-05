-- Grounded in multirisk-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def multirisk_gateUnitCostWei : Nat := 100000
def multirisk_gateMaxCap : Nat := 10000
def multirisk_gateDecimals : Nat := 18
inductive MultiriskGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
