-- Grounded in anonid-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anonid_kitUnitCostWei : Nat := 100000
def anonid_kitMaxCap : Nat := 10000
def anonid_kitDecimals : Nat := 18
inductive AnonidKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
