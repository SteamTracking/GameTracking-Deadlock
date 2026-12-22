// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_ToAllAGoodNightVData : public CitadelItemVData
{
	CEmbeddedSubclass< CCitadelModifier > m_CheerModifier;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_AOECastParticle;
};
