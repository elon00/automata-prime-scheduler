import LeanVerify.Transitions
namespace LeanVerify
def automata_prime_schedulerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= automata_prime_schedulerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
