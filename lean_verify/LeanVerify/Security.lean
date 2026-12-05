import LeanVerify.Invariants
namespace LeanVerify
theorem anonid_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anonid_kitMint st amt val = none := by
  simp [anonid_kitMint, hLock]

theorem anonid_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anonid_kitUnitCostWei) : anonid_kitMint st amt val = none := by
  unfold anonid_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem anonid_kit_zero_owner_rejected (st : ContractState) :
    anonid_kitAcceptOwner st 0 = none := by
  simp [anonid_kitAcceptOwner]
end LeanVerify
