import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_arbitrum_stylus_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_arbitrum_stylus_aiMint ethmumbai_arbitrum_stylus_aiInit 2 (2 * ethmumbai_arbitrum_stylus_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_arbitrum_stylus_aiMint { ethmumbai_arbitrum_stylus_aiInit with locked := 2 } 1 ethmumbai_arbitrum_stylus_aiUnitCostWei = none := by decide
example : ethmumbai_arbitrum_stylus_aiAcceptOwner ethmumbai_arbitrum_stylus_aiInit 0 = none := by decide
end LeanVerify
