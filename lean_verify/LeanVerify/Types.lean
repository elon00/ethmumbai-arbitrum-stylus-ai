-- Grounded in ethmumbai-arbitrum-stylus-ai (contracts/EMSTYLUSProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_arbitrum_stylus_aiUnitCostWei : Nat := 100000
def ethmumbai_arbitrum_stylus_aiMaxCap : Nat := 10000
def ethmumbai_arbitrum_stylus_aiDecimals : Nat := 9
inductive EthmumbaiArbitrumStylusAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
