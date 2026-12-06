import LeanVerify.Transitions
namespace LeanVerify
def validatrx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= validatrx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
