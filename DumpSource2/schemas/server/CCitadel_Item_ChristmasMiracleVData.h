// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_ChristmasMiracleVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_MiracleParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strMiracleSound;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_DeathImmuneModifier;
};
