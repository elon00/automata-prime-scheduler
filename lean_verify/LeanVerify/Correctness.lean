import LeanVerify.Security
namespace LeanVerify
theorem automata_prime_scheduler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : automata_prime_schedulerMint st amt val = some st') :
    st'.totalSupply <= automata_prime_schedulerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold automata_prime_schedulerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem automata_prime_scheduler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : automata_prime_schedulerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold automata_prime_schedulerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
