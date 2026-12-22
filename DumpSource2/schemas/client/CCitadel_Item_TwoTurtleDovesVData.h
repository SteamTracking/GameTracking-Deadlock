// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_TwoTurtleDovesVData : public CitadelItemVData
{
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_PeckParticle;
	// MPropertyStartGroup = "Modifiers"
	CEmbeddedSubclass< CCitadelModifier > m_SlowModifier;
};
