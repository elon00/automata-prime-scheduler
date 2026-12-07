import LeanVerify.Invariants
namespace LeanVerify
theorem automata_prime_scheduler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : automata_prime_schedulerMint st amt val = none := by
  simp [automata_prime_schedulerMint, hLock]

theorem automata_prime_scheduler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * automata_prime_schedulerUnitCostWei) : automata_prime_schedulerMint st amt val = none := by
  unfold automata_prime_schedulerMint
  simp [Nat.not_le_of_lt hUnder]

theorem automata_prime_scheduler_zero_owner_rejected (st : ContractState) :
    automata_prime_schedulerAcceptOwner st 0 = none := by
  simp [automata_prime_schedulerAcceptOwner]
end LeanVerify
