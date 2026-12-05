-- Grounded in kyber-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kyber_gateUnitCostWei : Nat := 100000
def kyber_gateMaxCap : Nat := 10000
def kyber_gateDecimals : Nat := 18
inductive KyberGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
