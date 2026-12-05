import LeanVerify.Invariants
namespace LeanVerify
theorem dawn_song_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dawn_song_aiMint st amt val = none := by
  simp [dawn_song_aiMint, hLock]

theorem dawn_song_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dawn_song_aiUnitCostWei) : dawn_song_aiMint st amt val = none := by
  unfold dawn_song_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem dawn_song_ai_zero_owner_rejected (st : ContractState) :
    dawn_song_aiAcceptOwner st 0 = none := by
  simp [dawn_song_aiAcceptOwner]
end LeanVerify
