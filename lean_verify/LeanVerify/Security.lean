import LeanVerify.Invariants
namespace LeanVerify
theorem ur_universal_cobot_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ur_universal_cobotMint st amt val = none := by
  simp [ur_universal_cobotMint, hLock]

theorem ur_universal_cobot_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ur_universal_cobotUnitCostWei) : ur_universal_cobotMint st amt val = none := by
  unfold ur_universal_cobotMint
  simp [Nat.not_le_of_lt hUnder]

theorem ur_universal_cobot_zero_owner_rejected (st : ContractState) :
    ur_universal_cobotAcceptOwner st 0 = none := by
  simp [ur_universal_cobotAcceptOwner]
end LeanVerify
