import LeanVerify.Correctness
namespace LeanVerify
def anonid_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anonid_kitMint anonid_kitInit 2 (2 * anonid_kitUnitCostWei)).isSome = true := by decide
example : anonid_kitMint { anonid_kitInit with locked := 2 } 1 anonid_kitUnitCostWei = none := by decide
example : anonid_kitAcceptOwner anonid_kitInit 0 = none := by decide
end LeanVerify
