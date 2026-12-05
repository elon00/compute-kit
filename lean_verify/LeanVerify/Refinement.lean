import LeanVerify.Correctness
namespace LeanVerify
def compute_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compute_kitMint compute_kitInit 2 (2 * compute_kitUnitCostWei)).isSome = true := by decide
example : compute_kitMint { compute_kitInit with locked := 2 } 1 compute_kitUnitCostWei = none := by decide
example : compute_kitAcceptOwner compute_kitInit 0 = none := by decide
end LeanVerify
