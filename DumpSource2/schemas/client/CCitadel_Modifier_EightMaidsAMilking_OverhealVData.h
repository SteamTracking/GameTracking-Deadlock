// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_EightMaidsAMilking_OverhealVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	CEmbeddedSubclass< CCitadelModifier > m_BarrierModifier;
	CUtlVector< EHealingTypes > m_vecIgnoredHealTypes;
};
