import LeanVerify.Invariants
namespace LeanVerify
theorem lesotho_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : lesotho_sovereign_aiExecute st n c sig = none := by
  simp [lesotho_sovereign_aiExecute, hP]

theorem lesotho_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    lesotho_sovereign_aiExecute st n c false = none := by
  simp [lesotho_sovereign_aiExecute]

theorem lesotho_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : lesotho_sovereign_aiExecute st n c sig = none := by
  unfold lesotho_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
