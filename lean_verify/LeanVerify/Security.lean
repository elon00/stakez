import LeanVerify.Invariants
namespace LeanVerify
theorem stakez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stakezMint st amt val = none := by
  simp [stakezMint, hLock]

theorem stakez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stakezUnitCostWei) : stakezMint st amt val = none := by
  unfold stakezMint
  simp [Nat.not_le_of_lt hUnder]

theorem stakez_zero_owner_rejected (st : ContractState) :
    stakezAcceptOwner st 0 = none := by
  simp [stakezAcceptOwner]
end LeanVerify
