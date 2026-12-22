// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_JollyOldElf_IntrinsicVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	float32 m_flHealCheckInterval; // = 0.1
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_HealParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_HealTrailParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strHealSound;
};
