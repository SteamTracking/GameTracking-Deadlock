// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_StaticSweaterVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ZapParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strZapSound;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_DisarmModifier;
};
