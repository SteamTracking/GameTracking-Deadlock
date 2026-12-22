// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_StrokeOfMidnight_ClockVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	float32 m_flTickingDuration; // = 10
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_RefreshParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strChimeSound;
	CSoundEventName m_strRefreshSound;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_ProcNotificationModifier;
	CEmbeddedSubclass< CCitadelModifier > m_TickingModifier;
};
