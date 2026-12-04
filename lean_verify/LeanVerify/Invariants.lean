import LeanVerify.Transitions
namespace LeanVerify
def pinnaclSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pinnaclMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
