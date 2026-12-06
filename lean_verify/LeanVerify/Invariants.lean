import LeanVerify.Transitions
namespace LeanVerify
def ur_universal_cobotSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ur_universal_cobotMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
