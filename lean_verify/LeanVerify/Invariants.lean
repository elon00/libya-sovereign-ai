import LeanVerify.Transitions
namespace LeanVerify
def libya_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= libya_sovereign_aiQuotaCap
end LeanVerify
