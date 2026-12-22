// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_SnowShovelVData : public CCitadel_Modifier_Intrinsic_BaseVData
{
	float32 m_flSnowConeParticleTime; // = 0.5
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_SnowConeParticle;
	CSoundEventName m_strThrowSound;
	CSoundEventName m_strHitConfirmSound;
	CEmbeddedSubclass< CCitadelModifier > m_SlowModifier;
};
