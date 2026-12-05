import LeanVerify.Invariants
namespace LeanVerify
theorem compute_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compute_kitMint st amt val = none := by
  simp [compute_kitMint, hLock]

theorem compute_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compute_kitUnitCostWei) : compute_kitMint st amt val = none := by
  unfold compute_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem compute_kit_zero_owner_rejected (st : ContractState) :
    compute_kitAcceptOwner st 0 = none := by
  simp [compute_kitAcceptOwner]
end LeanVerify
