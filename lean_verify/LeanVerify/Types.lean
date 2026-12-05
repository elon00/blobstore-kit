-- Grounded in blobstore-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blobstore_kitUnitCostWei : Nat := 100000
def blobstore_kitMaxCap : Nat := 10000
def blobstore_kitDecimals : Nat := 18
inductive BlobstoreKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
