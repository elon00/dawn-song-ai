import LeanVerify.Transitions
namespace LeanVerify
def dawn_song_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dawn_song_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
