import LeanVerify.Invariants
namespace LeanVerify
theorem kyber_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kyber_gateMint st amt val = none := by
  simp [kyber_gateMint, hLock]

theorem kyber_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kyber_gateUnitCostWei) : kyber_gateMint st amt val = none := by
  unfold kyber_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem kyber_gate_zero_owner_rejected (st : ContractState) :
    kyber_gateAcceptOwner st 0 = none := by
  simp [kyber_gateAcceptOwner]
end LeanVerify
