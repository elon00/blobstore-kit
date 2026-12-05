import LeanVerify.Transitions
namespace LeanVerify
def blobstore_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blobstore_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
