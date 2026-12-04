import LeanVerify.Invariants
namespace LeanVerify
theorem scout_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : scoutMint st amt val = none := by
  simp [scoutMint, hLock]

theorem scout_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * scoutUnitCostWei) : scoutMint st amt val = none := by
  unfold scoutMint
  simp [Nat.not_le_of_lt hUnder]

theorem scout_zero_owner_rejected (st : ContractState) :
    scoutAcceptOwner st 0 = none := by
  simp [scoutAcceptOwner]
end LeanVerify
