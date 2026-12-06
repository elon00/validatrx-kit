import LeanVerify.Correctness
namespace LeanVerify
def validatrx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (validatrx_kitMint validatrx_kitInit 2 (2 * validatrx_kitUnitCostWei)).isSome = true := by decide
example : validatrx_kitMint { validatrx_kitInit with locked := 2 } 1 validatrx_kitUnitCostWei = none := by decide
example : validatrx_kitAcceptOwner validatrx_kitInit 0 = none := by decide
end LeanVerify
