import LeanVerify.Invariants
namespace LeanVerify
theorem wire_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wireMint st amt val = none := by
  simp [wireMint, hLock]

theorem wire_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wireUnitCostWei) : wireMint st amt val = none := by
  unfold wireMint
  simp [Nat.not_le_of_lt hUnder]

theorem wire_zero_owner_rejected (st : ContractState) :
    wireAcceptOwner st 0 = none := by
  simp [wireAcceptOwner]
end LeanVerify
