import LeanVerify.Invariants
namespace LeanVerify
theorem validatrx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : validatrx_kitMint st amt val = none := by
  simp [validatrx_kitMint, hLock]

theorem validatrx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * validatrx_kitUnitCostWei) : validatrx_kitMint st amt val = none := by
  unfold validatrx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem validatrx_kit_zero_owner_rejected (st : ContractState) :
    validatrx_kitAcceptOwner st 0 = none := by
  simp [validatrx_kitAcceptOwner]
end LeanVerify
