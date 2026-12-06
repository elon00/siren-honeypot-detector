import LeanVerify.Invariants
namespace LeanVerify
theorem siren_honeypot_detector_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : siren_honeypot_detectorMint st amt val = none := by
  simp [siren_honeypot_detectorMint, hLock]

theorem siren_honeypot_detector_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * siren_honeypot_detectorUnitCostWei) : siren_honeypot_detectorMint st amt val = none := by
  unfold siren_honeypot_detectorMint
  simp [Nat.not_le_of_lt hUnder]

theorem siren_honeypot_detector_zero_owner_rejected (st : ContractState) :
    siren_honeypot_detectorAcceptOwner st 0 = none := by
  simp [siren_honeypot_detectorAcceptOwner]
end LeanVerify
