import LeanVerify.Transitions
namespace LeanVerify
def lesotho_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= lesotho_sovereign_aiQuotaCap
end LeanVerify
