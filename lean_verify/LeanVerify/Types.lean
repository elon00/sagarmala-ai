-- Grounded in sagarmala-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def sagarmala_aiQuotaCap : Nat := 10000
def sagarmala_aiEpochUnit : Nat := 100000
inductive SagarmalaAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
