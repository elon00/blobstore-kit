import LeanVerify.Invariants
namespace LeanVerify
theorem blobstore_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blobstore_kitMint st amt val = none := by
  simp [blobstore_kitMint, hLock]

theorem blobstore_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blobstore_kitUnitCostWei) : blobstore_kitMint st amt val = none := by
  unfold blobstore_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem blobstore_kit_zero_owner_rejected (st : ContractState) :
    blobstore_kitAcceptOwner st 0 = none := by
  simp [blobstore_kitAcceptOwner]
end LeanVerify
