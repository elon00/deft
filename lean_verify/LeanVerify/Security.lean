import LeanVerify.Invariants
namespace LeanVerify
theorem deft_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : deftMint st amt val = none := by
  simp [deftMint, hLock]

theorem deft_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * deftUnitCostWei) : deftMint st amt val = none := by
  unfold deftMint
  simp [Nat.not_le_of_lt hUnder]

theorem deft_zero_owner_rejected (st : ContractState) :
    deftAcceptOwner st 0 = none := by
  simp [deftAcceptOwner]
end LeanVerify
