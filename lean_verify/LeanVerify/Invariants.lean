import LeanVerify.Transitions
namespace LeanVerify
def sagarmala_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= sagarmala_aiQuotaCap
end LeanVerify
