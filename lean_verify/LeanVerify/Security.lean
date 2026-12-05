import LeanVerify.Invariants
namespace LeanVerify
theorem multirisk_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : multirisk_gateMint st amt val = none := by
  simp [multirisk_gateMint, hLock]

theorem multirisk_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * multirisk_gateUnitCostWei) : multirisk_gateMint st amt val = none := by
  unfold multirisk_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem multirisk_gate_zero_owner_rejected (st : ContractState) :
    multirisk_gateAcceptOwner st 0 = none := by
  simp [multirisk_gateAcceptOwner]
end LeanVerify
