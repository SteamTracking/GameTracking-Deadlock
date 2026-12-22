// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_WarmMittensVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	float32 m_flHeavyMeleeSweepInterval; // = 0.05
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strWarmAllySound;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_WarmedModifier;
	CEmbeddedSubclass< CCitadelModifier > m_AllyCooldownModifier;
};
