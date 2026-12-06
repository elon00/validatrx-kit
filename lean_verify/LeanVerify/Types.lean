-- Grounded in validatrx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def validatrx_kitUnitCostWei : Nat := 100000
def validatrx_kitMaxCap : Nat := 10000
def validatrx_kitDecimals : Nat := 18
inductive ValidatrxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
