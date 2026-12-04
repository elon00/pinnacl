import LeanVerify.Correctness
namespace LeanVerify
def pinnaclInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pinnaclMint pinnaclInit 2 (2 * pinnaclUnitCostWei)).isSome = true := by decide
example : pinnaclMint { pinnaclInit with locked := 2 } 1 pinnaclUnitCostWei = none := by decide
example : pinnaclAcceptOwner pinnaclInit 0 = none := by decide
end LeanVerify
