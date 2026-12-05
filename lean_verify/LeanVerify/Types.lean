-- Grounded in omniverse-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def omniverse_aiUnitCostWei : Nat := 1
def omniverse_aiMaxCap : Nat := 10000
def omniverse_aiDecimals : Nat := 9
inductive OmniverseAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
