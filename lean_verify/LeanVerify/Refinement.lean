import LeanVerify.Correctness
namespace LeanVerify
def kyber_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kyber_gateMint kyber_gateInit 2 (2 * kyber_gateUnitCostWei)).isSome = true := by decide
example : kyber_gateMint { kyber_gateInit with locked := 2 } 1 kyber_gateUnitCostWei = none := by decide
example : kyber_gateAcceptOwner kyber_gateInit 0 = none := by decide
end LeanVerify
