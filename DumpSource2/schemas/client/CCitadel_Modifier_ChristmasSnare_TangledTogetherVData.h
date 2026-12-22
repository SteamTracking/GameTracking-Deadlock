// MHasKV3TransferPolymorphicClassname
class CCitadel_Modifier_ChristmasSnare_TangledTogetherVData : public CCitadelModifierVData
{
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ChainedParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_DebuffParticle;
	float32 m_flPartnerCheckInterval; // = 0.1
};
