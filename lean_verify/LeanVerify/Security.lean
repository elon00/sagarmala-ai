import LeanVerify.Invariants
namespace LeanVerify
theorem sagarmala_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : sagarmala_aiExecute st n c sig = none := by
  simp [sagarmala_aiExecute, hP]

theorem sagarmala_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    sagarmala_aiExecute st n c false = none := by
  simp [sagarmala_aiExecute]

theorem sagarmala_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : sagarmala_aiExecute st n c sig = none := by
  unfold sagarmala_aiExecute
  rw [hSeen]
  simp
end LeanVerify
