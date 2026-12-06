import LeanVerify.Invariants
namespace LeanVerify
theorem libya_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : libya_sovereign_aiExecute st n c sig = none := by
  simp [libya_sovereign_aiExecute, hP]

theorem libya_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    libya_sovereign_aiExecute st n c false = none := by
  simp [libya_sovereign_aiExecute]

theorem libya_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : libya_sovereign_aiExecute st n c sig = none := by
  unfold libya_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
