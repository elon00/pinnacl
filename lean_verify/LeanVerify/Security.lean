import LeanVerify.Invariants
namespace LeanVerify
theorem pinnacl_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pinnaclMint st amt val = none := by
  simp [pinnaclMint, hLock]

theorem pinnacl_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pinnaclUnitCostWei) : pinnaclMint st amt val = none := by
  unfold pinnaclMint
  simp [Nat.not_le_of_lt hUnder]

theorem pinnacl_zero_owner_rejected (st : ContractState) :
    pinnaclAcceptOwner st 0 = none := by
  simp [pinnaclAcceptOwner]
end LeanVerify
