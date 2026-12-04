-- Grounded in pinnacl (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pinnaclUnitCostWei : Nat := 1
def pinnaclMaxCap : Nat := 10000
def pinnaclDecimals : Nat := 9
inductive PinnaclErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
