// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_ChristmasMorning_IntrinsicVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_HealParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strHealSound;
	CEmbeddedSubclass< CCitadelModifier > m_MoveSpeedModifier;
};
