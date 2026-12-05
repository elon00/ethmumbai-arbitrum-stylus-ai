import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_arbitrum_stylus_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_arbitrum_stylus_aiMint st amt val = none := by
  simp [ethmumbai_arbitrum_stylus_aiMint, hLock]

theorem ethmumbai_arbitrum_stylus_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_arbitrum_stylus_aiUnitCostWei) : ethmumbai_arbitrum_stylus_aiMint st amt val = none := by
  unfold ethmumbai_arbitrum_stylus_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_arbitrum_stylus_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_arbitrum_stylus_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_arbitrum_stylus_aiAcceptOwner]
end LeanVerify
