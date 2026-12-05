import LeanVerify.Correctness
namespace LeanVerify
def dawn_song_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dawn_song_aiMint dawn_song_aiInit 2 (2 * dawn_song_aiUnitCostWei)).isSome = true := by decide
example : dawn_song_aiMint { dawn_song_aiInit with locked := 2 } 1 dawn_song_aiUnitCostWei = none := by decide
example : dawn_song_aiAcceptOwner dawn_song_aiInit 0 = none := by decide
end LeanVerify
