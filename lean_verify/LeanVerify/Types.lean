-- Grounded in dawn-song-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def dawn_song_aiUnitCostWei : Nat := 1
def dawn_song_aiMaxCap : Nat := 10000
def dawn_song_aiDecimals : Nat := 9
inductive DawnSongAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
