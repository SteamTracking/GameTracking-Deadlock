// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_GhostOfChristmasPastVData : public CitadelItemVData
{
	CEmbeddedSubclass< CCitadelModifier > m_TeleportCameraModifier;
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_RewindTrailParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ArriveParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strArriveSound;
};
