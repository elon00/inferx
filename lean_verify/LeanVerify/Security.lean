import LeanVerify.Invariants
namespace LeanVerify
theorem inferx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : inferxMint st amt val = none := by
  simp [inferxMint, hLock]

theorem inferx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * inferxUnitCostWei) : inferxMint st amt val = none := by
  unfold inferxMint
  simp [Nat.not_le_of_lt hUnder]

theorem inferx_zero_owner_rejected (st : ContractState) :
    inferxAcceptOwner st 0 = none := by
  simp [inferxAcceptOwner]
end LeanVerify
