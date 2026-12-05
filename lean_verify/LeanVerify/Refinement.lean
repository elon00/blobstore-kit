import LeanVerify.Correctness
namespace LeanVerify
def blobstore_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blobstore_kitMint blobstore_kitInit 2 (2 * blobstore_kitUnitCostWei)).isSome = true := by decide
example : blobstore_kitMint { blobstore_kitInit with locked := 2 } 1 blobstore_kitUnitCostWei = none := by decide
example : blobstore_kitAcceptOwner blobstore_kitInit 0 = none := by decide
end LeanVerify
