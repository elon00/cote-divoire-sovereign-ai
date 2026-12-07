import LeanVerify.Transitions
namespace LeanVerify
def cote_divoire_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= cote_divoire_sovereign_aiQuotaCap
end LeanVerify
