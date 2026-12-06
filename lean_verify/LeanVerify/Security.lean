import LeanVerify.Invariants
namespace LeanVerify
theorem cote_divoire_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : cote_divoire_sovereign_aiExecute st n c sig = none := by
  simp [cote_divoire_sovereign_aiExecute, hP]

theorem cote_divoire_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    cote_divoire_sovereign_aiExecute st n c false = none := by
  simp [cote_divoire_sovereign_aiExecute]

theorem cote_divoire_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : cote_divoire_sovereign_aiExecute st n c sig = none := by
  unfold cote_divoire_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
