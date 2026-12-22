// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_PopgunVData : public CitadelItemVData
{
	CEmbeddedSubclass< CCitadelModifier > m_AirControlModifier;
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_SelfLaunchParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_BlastParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_HitParticle;
};
