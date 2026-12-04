import LeanVerify.Invariants
namespace LeanVerify
theorem fixx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fixxMint st amt val = none := by
  simp [fixxMint, hLock]

theorem fixx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fixxUnitCostWei) : fixxMint st amt val = none := by
  unfold fixxMint
  simp [Nat.not_le_of_lt hUnder]

theorem fixx_zero_owner_rejected (st : ContractState) :
    fixxAcceptOwner st 0 = none := by
  simp [fixxAcceptOwner]
end LeanVerify
