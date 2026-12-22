// MHasKV3TransferPolymorphicClassname
class CCitadel_Item_HomeForChristmasVData : public CitadelItemVData
{
	// MPropertyStartGroup = "Visuals"
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_DepartParticle;
	CResourceNameTyped< CWeakHandle< InfoForResourceTypeIParticleSystemDefinition > > m_ArriveParticle;
	// MPropertyStartGroup = "Sounds"
	CSoundEventName m_strDepartSound;
	CSoundEventName m_strArriveSound;
};
