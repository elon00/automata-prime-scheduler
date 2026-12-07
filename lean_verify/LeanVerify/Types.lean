-- Grounded in automata-prime-scheduler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def automata_prime_schedulerUnitCostWei : Nat := 100000
def automata_prime_schedulerMaxCap : Nat := 10000
def automata_prime_schedulerDecimals : Nat := 18
inductive AutomataPrimeSchedulerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
