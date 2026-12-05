import LeanVerify.Invariants
namespace LeanVerify
theorem syndic_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : syndicMint st amt val = none := by
  simp [syndicMint, hLock]

theorem syndic_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * syndicUnitCostWei) : syndicMint st amt val = none := by
  unfold syndicMint
  simp [Nat.not_le_of_lt hUnder]

theorem syndic_zero_owner_rejected (st : ContractState) :
    syndicAcceptOwner st 0 = none := by
  simp [syndicAcceptOwner]
end LeanVerify
