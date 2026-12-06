import LeanVerify.Correctness
namespace LeanVerify
def automata_prime_schedulerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (automata_prime_schedulerMint automata_prime_schedulerInit 2 (2 * automata_prime_schedulerUnitCostWei)).isSome = true := by decide
example : automata_prime_schedulerMint { automata_prime_schedulerInit with locked := 2 } 1 automata_prime_schedulerUnitCostWei = none := by decide
example : automata_prime_schedulerAcceptOwner automata_prime_schedulerInit 0 = none := by decide
end LeanVerify
